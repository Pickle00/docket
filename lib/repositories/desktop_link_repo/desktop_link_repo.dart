import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/link_transport.dart';
import 'package:docket/core/network/phone_discovery.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/repositories/desktop_link_repo/phone_session.dart';
import 'package:docket/repositories/desktop_link_repo/reconnect_scheduler.dart';
import 'package:docket/repositories/device_repo/device_repo.dart';

/// The PC's side of the link: finds phones, pairs, and reconnects by itself.
class DesktopLinkRepo {
  DesktopLinkRepo({
    required DeviceRepo devices,
    required PhoneFinder finder,
    LinkTimings timings = const LinkTimings(),
  }) : _devices = devices,
       _finder = finder,
       _timings = timings {
    _scheduler = ReconnectScheduler(
      timings: timings,
      onAttempt: () => unawaited(_reconnectAttempt()),
      onNetworkChanged: () => unawaited(_searchAgain()),
    );
  }

  final DeviceRepo _devices;
  final PhoneFinder _finder;
  final LinkTimings _timings;
  late final ReconnectScheduler _scheduler;

  final StreamController<DesktopLinkStatusModel> _status =
      StreamController.broadcast();
  final StreamController<LinkMessageModel> _commands =
      StreamController.broadcast();

  late PcIdentityModel _identity;
  List<PairedPhoneModel> _paired = [];
  List<DiscoveredPhoneModel> _nearby = [];
  StreamSubscription<List<DiscoveredPhoneModel>>? _finding;
  DesktopLinkPhase _phase = DesktopLinkPhase.finding;
  DesktopLinkProblem? _problem;
  PhoneSession? _session;
  String? _targetId;
  String? _targetName;

  /// Goes up whenever the user or a newer attempt takes over, so that a slow
  /// older attempt can tell that its result no longer matters.
  int _attempt = 0;
  int? _dialing;

  Stream<DesktopLinkStatusModel> get status => _status.stream;

  /// What the connected phone asks for.
  Stream<LinkMessageModel> get commands => _commands.stream;

  /// Without a connected phone, nothing is sent and nothing is kept for later.
  void send(String type, Map<String, dynamic> data) =>
      _connectedSession?.channel.send(type, data);

  void sendImage(Uint8List bytes) =>
      _connectedSession?.channel.sendImage(bytes);

  PhoneSession? get _connectedSession =>
      _session?.stage == PhoneSessionStage.connected ? _session : null;

  DesktopLinkStatusModel get current => DesktopLinkStatusModel(
    phase: _phase,
    nearby: List.unmodifiable(_nearby),
    pairedPhones: List.unmodifiable(_paired),
    phoneId: _targetId,
    phoneName: _targetName,
    code: _session?.code,
    confirmedHere: _session?.confirmedHere ?? false,
    problem: _problem,
  );

  Future<DesktopLinkStatusModel> start() async {
    if (_finding != null) return current;
    _identity = await _devices.pcIdentity();
    _paired = await _devices.pairedPhones();
    _finding = _finder.phones.listen(_onPhones);
    final remembered = _paired.where((phone) => phone.autoConnect).toList()
      ..sort((a, b) => b.lastConnected.compareTo(a.lastConnected));
    if (remembered.isEmpty) {
      await _search();
    } else {
      _beginReconnecting(remembered.first);
    }
    return current;
  }

  Future<void> stop() async {
    _attempt++;
    _scheduler.stop();
    await _finding?.cancel();
    _finding = null;
    await _finder.stop();
    await _dropSession();
  }

  /// Connects to a phone from the list. An unknown phone is paired first.
  Future<void> connect(DiscoveredPhoneModel phone) async {
    final known = _pairedPhone(phone.id);
    _targetId = phone.id;
    _targetName = known?.name ?? phone.name;
    await _connectOnce(
      host: phone.host,
      port: phone.port,
      expected: known?.fingerprint,
    );
  }

  /// Connects to a typed address.
  Future<void> connectToAddress(String input) async {
    final address = parsePhoneAddress(input);
    _targetId = null;
    _targetName = null;
    await _connectOnce(host: address.host, port: address.port);
  }

  /// Goes back to a paired phone that is not nearby yet.
  void waitFor(String phoneId) {
    final phone = _pairedPhone(phoneId);
    if (phone != null) _beginReconnecting(phone);
  }

  void confirmCode() {
    final session = _session;
    if (session == null || session.stage != PhoneSessionStage.comparing) return;
    session.confirmedHere = true;
    session.channel.send(LinkMessageType.pairConfirm);
    _publish();
  }

  /// Stops whatever is going on and does not come back by itself.
  Future<void> disconnect() async {
    _attempt++;
    _scheduler.stop();
    final session = _session;
    if (session != null &&
        (session.stage == PhoneSessionStage.comparing ||
            session.stage == PhoneSessionStage.committed)) {
      session.channel.send(LinkMessageType.pairCancel);
    }
    await _dropSession();
    final target = _targetId;
    _show(DesktopLinkPhase.finding);
    if (target != null) await _setAutoConnect(target, enabled: false);
    await _search();
  }

  Future<void> forget(String phoneId) async {
    if (_targetId == phoneId) await disconnect();
    _paired = [..._paired]..removeWhere((phone) => phone.id == phoneId);
    await _devices.savePairedPhones(_paired);
    _publish();
  }

  /// Clears the old pairing after the phone's certificate changed, so that the
  /// phone can be paired from the start.
  Future<void> pairAgain() async {
    final target = _targetId;
    if (target != null) await forget(target);
  }

  Future<void> _connectOnce({
    required String host,
    required int port,
    String? expected,
  }) async {
    _scheduler.stop();
    await _dropSession();
    _show(DesktopLinkPhase.connecting);
    await _dial(host: host, port: port, expected: expected, mayPair: true);
  }

  // --- Reconnecting ---------------------------------------------------------

  void _beginReconnecting(PairedPhoneModel phone) {
    _attempt++;
    _targetId = phone.id;
    _targetName = phone.name;
    _show(DesktopLinkPhase.reconnecting);
    _scheduler
      ..stop()
      ..start()
      ..attemptNow();
    unawaited(_searchAgain());
  }

  Future<void> _reconnectAttempt() async {
    final phone = _pairedPhone(_targetId);
    if (phone == null || _phase != DesktopLinkPhase.reconnecting) return;
    if (_dialing == _attempt || _session != null) return;
    final heard = _nearby.where((other) => other.id == phone.id).firstOrNull;
    await _dial(
      host: heard?.host ?? phone.host,
      port: heard?.port ?? phone.port,
      expected: phone.fingerprint,
      mayPair: false,
    );
  }

  void _onPhones(List<DiscoveredPhoneModel> phones) {
    final before = _nearby.where((phone) => phone.id == _targetId).firstOrNull;
    final now = phones.where((phone) => phone.id == _targetId).firstOrNull;
    _nearby = phones;
    _publish();
    if (_phase == DesktopLinkPhase.reconnecting &&
        now != null &&
        now != before) {
      _scheduler.attemptNow();
    }
  }

  /// A fresh search reports phones that are already announcing themselves, and
  /// works again after the network it started on went away.
  Future<void> _searchAgain() async {
    await _finder.stop();
    if (_phase != DesktopLinkPhase.connected) await _search();
  }

  Future<void> _search() async {
    try {
      await _finder.start();
    } on NetworkException {
      // Typing the address still works when searching does not.
    }
  }

  // --- One connection -------------------------------------------------------

  Future<void> _dial({
    required String host,
    required int port,
    required bool mayPair,
    String? expected,
  }) async {
    final attempt = ++_attempt;
    _dialing = attempt;
    try {
      final channel = await LinkDialer.dial(
        host: host,
        port: port,
        timings: _timings,
        expectedFingerprint: expected,
      );
      if (attempt != _attempt) return unawaited(channel.close());
      _open(
        PhoneSession(
          channel: channel,
          host: host,
          port: port,
          mayPair: mayPair,
        ),
      );
    } on IdentityChangedException {
      if (attempt == _attempt) _showIdentityChanged();
    } on NetworkException {
      if (attempt == _attempt) _failed(DesktopLinkProblem.unreachable);
    } finally {
      if (_dialing == attempt) _dialing = null;
    }
  }

  void _open(PhoneSession session) {
    _session = session;
    session.channel.messages
        .asyncMap((message) => _handle(session, message))
        .listen(null, onError: (Object _) => _lost(session));
    unawaited(session.channel.done.then((_) => _lost(session)));
    session.expireAfter(_timings.handshake, () => _lost(session));
  }

  Future<void> _handle(PhoneSession session, LinkMessageModel message) async {
    if (!identical(_session, session)) return;
    if (message.v != LinkProtocol.version) {
      return _refused(session, RefusalReason.version);
    }
    if (!LinkMessageType.known.contains(message.type)) return;
    if (message.type == LinkMessageType.refused) {
      return _refused(session, RefusedModel.fromJson(message.data).reason);
    }
    switch ((session.stage, message.type)) {
      case (PhoneSessionStage.greeting, LinkMessageType.hello):
        await _greet(session, HelloModel.fromJson(message.data));
      case (PhoneSessionStage.loggingIn, LinkMessageType.accepted):
        await _connected(session, AcceptedModel.fromJson(message.data));
      case (PhoneSessionStage.committed, LinkMessageType.pairNonce):
        await _showCode(session, NonceModel.fromJson(message.data));
      case (PhoneSessionStage.comparing, LinkMessageType.pairDone)
          when session.confirmedHere:
        await _connected(session, AcceptedModel.fromJson(message.data));
      case (
        PhoneSessionStage.committed || PhoneSessionStage.comparing,
        LinkMessageType.pairCancel,
      ):
        await _refused(session, RefusalReason.pairingFailed);
      case (PhoneSessionStage.connected, LinkMessageType.command):
        _commands.add(message);
      default:
        _lost(session);
    }
  }

  Future<void> _greet(PhoneSession session, HelloModel hello) async {
    session.hello = hello;
    final known = _pairedPhone(hello.phoneId);
    if (known != null) {
      _targetId = known.id;
      _targetName = known.name;
      if (known.fingerprint != session.channel.phoneFingerprint) {
        await _dropSession();
        return _showIdentityChanged();
      }
      return _login(session, hello);
    }
    if (!session.mayPair) return _lost(session);
    if (!hello.visible) return _refused(session, RefusalReason.notVisible);
    await _requestPairing(session, hello);
  }

  Future<void> _login(PhoneSession session, HelloModel hello) async {
    session.stage = PhoneSessionStage.loggingIn;
    final signature = await LinkSecurity.signLogin(
      seed: base64.decode(_identity.keySeed),
      phoneFingerprint: session.channel.phoneFingerprint,
      pcId: _identity.id,
      phoneNonce: _decode(hello.nonce, LinkSecurity.nonceLength),
    );
    session.channel.send(
      LinkMessageType.auth,
      AuthModel(
        pcId: _identity.id,
        signature: base64.encode(signature),
      ).toJson(),
    );
  }

  Future<void> _requestPairing(PhoneSession session, HelloModel hello) async {
    _targetId = hello.phoneId;
    _targetName = cleanDeviceName(hello.name, fallback: 'Phone');
    final nonce = LinkSecurity.randomBytes(LinkSecurity.nonceLength);
    final publicKey = await _publicKey();
    if (!identical(_session, session)) return;
    session
      ..pairNonce = nonce
      ..stage = PhoneSessionStage.committed;
    session.channel.send(
      LinkMessageType.pairRequest,
      PairRequestModel(
        pcId: _identity.id,
        name: _identity.name,
        publicKey: base64.encode(publicKey),
        commitment: base64.encode(
          LinkSecurity.commitment(
            phoneFingerprint: session.channel.phoneFingerprint,
            pcPublicKey: publicKey,
            pcNonce: nonce,
          ),
        ),
      ).toJson(),
    );
  }

  Future<void> _showCode(PhoneSession session, NonceModel phoneNonce) async {
    final nonce = session.pairNonce!;
    final publicKey = await _publicKey();
    if (!identical(_session, session)) return;
    session
      ..code = LinkSecurity.comparisonCode(
        phoneFingerprint: session.channel.phoneFingerprint,
        phoneId: session.hello!.phoneId,
        pcId: _identity.id,
        pcPublicKey: publicKey,
        pcNonce: nonce,
        phoneNonce: _decode(phoneNonce.nonce, LinkSecurity.nonceLength),
      )
      ..stage = PhoneSessionStage.comparing
      ..expireAfter(_timings.pairing, () => _lost(session));
    session.channel.send(
      LinkMessageType.pairReveal,
      NonceModel(nonce: base64.encode(nonce)).toJson(),
    );
    _show(DesktopLinkPhase.comparing);
  }

  Future<void> _connected(PhoneSession session, AcceptedModel accepted) async {
    session
      ..clearDeadline()
      ..code = null
      ..stage = PhoneSessionStage.connected;
    _scheduler.stop();
    final phone = PairedPhoneModel(
      id: session.hello!.phoneId,
      name: cleanDeviceName(accepted.name, fallback: 'Phone'),
      fingerprint: session.channel.phoneFingerprint,
      host: session.host,
      port: session.port,
      autoConnect: true,
      lastConnected: DateTime.now(),
    );
    _targetName = phone.name;
    // Only one phone at a time comes back by itself.
    _paired = [
      for (final other in _paired)
        if (other.id != phone.id) other.copyWith(autoConnect: false),
      phone,
    ];
    _show(DesktopLinkPhase.connected);
    await _finder.stop();
    _nearby = [];
    await _devices.savePairedPhones(_paired);
    _publish();
  }

  Future<void> _refused(PhoneSession session, RefusalReason reason) async {
    if (!identical(_session, session)) return;
    await _dropSession();
    switch (reason) {
      case RefusalReason.busy:
        // The phone announces itself again once it is free.
        _failed(DesktopLinkProblem.busy);
      case RefusalReason.notPaired:
        await _giveUp(DesktopLinkProblem.forgotten);
      case RefusalReason.version:
        await _giveUp(DesktopLinkProblem.versionMismatch);
      case RefusalReason.notVisible:
        await _giveUp(DesktopLinkProblem.notVisible);
      case RefusalReason.pairingFailed || RefusalReason.unknown:
        await _giveUp(DesktopLinkProblem.pairingFailed);
    }
  }

  void _lost(PhoneSession session) {
    if (!identical(_session, session)) return;
    final wasConnected = session.stage == PhoneSessionStage.connected;
    final wasPairing =
        session.stage == PhoneSessionStage.comparing ||
        session.stage == PhoneSessionStage.committed;
    unawaited(_dropSession());
    final phone = _pairedPhone(_targetId);
    if (wasConnected && phone != null) return _beginReconnecting(phone);
    _failed(
      wasPairing
          ? DesktopLinkProblem.pairingFailed
          : DesktopLinkProblem.unreachable,
    );
  }

  /// A failed attempt: keep trying while reconnecting, otherwise tell the user.
  void _failed(DesktopLinkProblem problem) {
    if (_scheduler.isRunning) {
      _show(DesktopLinkPhase.reconnecting, problem: problem);
      _scheduler.attemptFailed();
      return;
    }
    _show(DesktopLinkPhase.finding, problem: problem);
    unawaited(_search());
  }

  Future<void> _giveUp(DesktopLinkProblem problem) async {
    _scheduler.stop();
    final target = _targetId;
    if (problem == DesktopLinkProblem.forgotten) {
      // The phone deleted its half of the pairing, so this half is useless.
      _paired = [..._paired]..removeWhere((phone) => phone.id == target);
      await _devices.savePairedPhones(_paired);
    }
    _show(DesktopLinkPhase.finding, problem: problem);
    await _search();
  }

  void _showIdentityChanged() {
    _scheduler.stop();
    final target = _targetId;
    _show(DesktopLinkPhase.identityChanged);
    if (target != null) unawaited(_setAutoConnect(target, enabled: false));
    unawaited(_search());
  }

  Future<void> _dropSession() async {
    final session = _session;
    _session = null;
    if (session == null) return;
    session
      ..clearDeadline()
      ..stage = PhoneSessionStage.ended;
    await session.channel.close();
  }

  Future<void> _setAutoConnect(String id, {required bool enabled}) async {
    if (_pairedPhone(id) == null) return;
    _paired = [
      for (final phone in _paired)
        phone.id == id ? phone.copyWith(autoConnect: enabled) : phone,
    ];
    await _devices.savePairedPhones(_paired);
  }

  void _show(DesktopLinkPhase phase, {DesktopLinkProblem? problem}) {
    _phase = phase;
    _problem = problem;
    _publish();
  }

  void _publish() {
    if (!_status.isClosed) _status.add(current);
  }

  PairedPhoneModel? _pairedPhone(String? id) =>
      _paired.where((phone) => phone.id == id).firstOrNull;

  Future<Uint8List> _publicKey() =>
      LinkSecurity.publicKeyOf(base64.decode(_identity.keySeed));

  Uint8List _decode(String text, int length) {
    final bytes = base64.decode(text);
    if (bytes.length != length) throw const FormatException('Wrong length');
    return bytes;
  }
}
