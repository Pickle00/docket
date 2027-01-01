import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/link_channel.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/link_transport.dart';
import 'package:docket/core/network/phone_discovery.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/security/phone_certificate.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/repositories/device_repo/device_repo.dart';
import 'package:docket/repositories/phone_link_repo/pc_session.dart';

/// The phone's side of the link: accepts PCs, pairs with them, and shows one.
class PhoneLinkRepo {
  PhoneLinkRepo({
    required DeviceRepo devices,
    required PhoneAnnouncer announcer,
    LinkTimings timings = const LinkTimings(),
    int port = LinkProtocol.defaultPort,
  }) : _devices = devices,
       _announcer = announcer,
       _timings = timings,
       _wantedPort = port;

  final DeviceRepo _devices;
  final PhoneAnnouncer _announcer;
  final LinkTimings _timings;
  final int _wantedPort;

  final StreamController<PhoneLinkStatusModel> _status =
      StreamController.broadcast();
  final StreamController<LinkMessageModel> _display =
      StreamController.broadcast();
  final Set<PcSession> _sessions = {};

  late PhoneIdentityModel _identity;
  List<PairedPcModel> _paired = [];
  List<String> _addresses = [];
  LinkServer? _server;
  PcSession? _active;
  bool _visible = false;
  int _failedPairings = 0;
  String? _lastPcName;
  Timer? _visibilityTimer;
  Timer? _networkTimer;
  Future<void> _announcing = Future.value();

  Stream<PhoneLinkStatusModel> get status => _status.stream;

  /// What the connected PC wants shown.
  Stream<LinkMessageModel> get display => _display.stream;

  void send(String type, Map<String, dynamic> data) =>
      _active?.channel.send(type, data);

  int get port => _server?.port ?? _wantedPort;

  PcSession? get _pairing =>
      _sessions.where((session) => session.isPairing).firstOrNull;

  PhoneLinkStatusModel get current {
    final active = _active;
    final comparing = _sessions
        .where((session) => session.stage == PcSessionStage.comparing)
        .firstOrNull;
    return PhoneLinkStatusModel(
      phoneName: _identity.name,
      phase: comparing != null
          ? PhoneLinkPhase.comparing
          : active != null
          ? PhoneLinkPhase.connected
          : PhoneLinkPhase.waiting,
      visible: _visible,
      addresses: _addresses,
      pairedPcs: List.unmodifiable(_paired),
      pcId: (comparing ?? active)?.pcId,
      pcName: (comparing ?? active)?.pcName ?? _lastPcName,
      code: comparing?.code,
      confirmedHere: comparing?.confirmedHere ?? false,
    );
  }

  Future<PhoneLinkStatusModel> start() async {
    if (_server != null) return current;
    _identity = await _devices.phoneIdentity();
    _paired = await _devices.pairedPcs();
    _server = await LinkServer.start(
      certificate: PhoneCertificate(
        certificatePem: _identity.certificatePem,
        privateKeyPem: _identity.privateKeyPem,
      ),
      ping: _timings.ping,
      onChannel: _onChannel,
      port: _wantedPort,
    );
    await refreshNetwork();
    _networkTimer = Timer.periodic(
      _timings.environmentCheck,
      (_) => unawaited(_checkNetwork()),
    );
    return current;
  }

  Future<void> stop() async {
    _visibilityTimer?.cancel();
    _networkTimer?.cancel();
    _visible = false;
    for (final session in _sessions.toList()) {
      await _end(session);
    }
    final server = _server;
    _server = null;
    await _announcing;
    await _announcer.stop();
    await server?.stop();
  }

  /// Reads the address again and repeats the announcement, for example after
  /// the app returns to the screen or the Wi-Fi changed.
  Future<void> refreshNetwork() async {
    if (_server == null) return;
    _addresses = await _readAddresses();
    _publish();
    await _announce();
  }

  Future<List<String>> _readAddresses() async => [
    for (final address in await localAddresses())
      formatPhoneAddress(address, port),
  ];

  Future<void> _checkNetwork() async {
    final addresses = await _readAddresses();
    if (addresses.join() != _addresses.join()) await refreshNetwork();
  }

  Future<void> setVisible({required bool visible}) async {
    _visibilityTimer?.cancel();
    if (visible) {
      _failedPairings = 0;
      _visibilityTimer = Timer(
        _timings.visibility,
        () => unawaited(setVisible(visible: false)),
      );
    }
    if (_visible == visible) return;
    _visible = visible;
    _publish();
    await _announce();
  }

  void confirmCode() {
    final session = _pairing;
    if (session == null || session.stage != PcSessionStage.comparing) return;
    session.confirmedHere = true;
    _publish();
    unawaited(
      _finishPairingIfReady(
        session,
      ).catchError((Object _) => _failPairing(session)),
    );
  }

  Future<void> rejectCode() async {
    final session = _pairing;
    if (session == null) return;
    session.channel.send(LinkMessageType.pairCancel);
    await _failPairing(session);
  }

  Future<void> forget(String pcId) async {
    _paired = [..._paired]..removeWhere((pc) => pc.id == pcId);
    await _devices.savePairedPcs(_paired);
    final active = _active;
    if (active?.pcId == pcId) await _refuse(active!, RefusalReason.notPaired);
    _lastPcName = null;
    _publish();
  }

  Future<void> rename(String name) async {
    _identity = _identity.copyWith(
      name: cleanDeviceName(name, fallback: _identity.name),
    );
    await _devices.savePhoneIdentity(_identity);
    _publish();
    await _announce();
  }

  void _onChannel(LinkChannel channel) {
    final pending = _sessions.where((session) => session.isPending).length;
    if (_server == null || pending >= LinkProtocol.maxPendingConnections) {
      unawaited(channel.close());
      return;
    }
    final session = PcSession(channel);
    _sessions.add(session);
    // Handled strictly one after another, because checks are asynchronous.
    channel.messages
        .asyncMap((message) => _handle(session, message))
        .listen(null, onError: (Object _) => unawaited(_end(session)));
    unawaited(channel.done.then((_) => _end(session)));
    session.expireAfter(_timings.handshake, () => unawaited(_end(session)));
    channel.send(
      LinkMessageType.hello,
      HelloModel(
        phoneId: _identity.id,
        nonce: base64.encode(session.loginNonce),
        visible: _visible,
        name: _visible ? _identity.name : null,
      ).toJson(),
    );
  }

  Future<void> _handle(PcSession session, LinkMessageModel message) async {
    if (session.stage == PcSessionStage.ended) return;
    if (message.v != LinkProtocol.version) {
      return _refuse(session, RefusalReason.version);
    }
    if (!LinkMessageType.known.contains(message.type)) return;
    switch ((session.stage, message.type)) {
      case (PcSessionStage.greeting, LinkMessageType.auth):
        await _login(session, AuthModel.fromJson(message.data));
      case (PcSessionStage.greeting, LinkMessageType.pairRequest):
        await _beginPairing(session, PairRequestModel.fromJson(message.data));
      case (PcSessionStage.committed, LinkMessageType.pairReveal):
        await _showCode(session, NonceModel.fromJson(message.data));
      case (PcSessionStage.comparing, LinkMessageType.pairConfirm):
        session.confirmedThere = true;
        await _finishPairingIfReady(session);
      case (
        PcSessionStage.committed || PcSessionStage.comparing,
        LinkMessageType.pairCancel,
      ):
        await _failPairing(session);
      case (PcSessionStage.connected, final type)
          when LinkMessageType.display.contains(type):
        if (identical(_active, session)) _display.add(message);
      default:
        await _end(session);
    }
  }

  Future<void> _login(PcSession session, AuthModel login) async {
    final pc = _paired.where((pc) => pc.id == login.pcId).firstOrNull;
    if (pc == null) return _refuse(session, RefusalReason.notPaired);
    final signature = _decode(login.signature, LinkSecurity.signatureLength);
    final genuine = await LinkSecurity.verifyLogin(
      signature: signature,
      pcPublicKey: _decode(pc.publicKey, LinkSecurity.publicKeyLength),
      phoneFingerprint: session.channel.phoneFingerprint,
      pcId: pc.id,
      phoneNonce: session.loginNonce,
    );
    // The user may have forgotten this PC while the signature was checked.
    if (!genuine || !_paired.contains(pc)) {
      return _refuse(session, RefusalReason.notPaired);
    }
    if (session.stage != PcSessionStage.greeting) return;
    final active = _active;
    if (active != null && active.pcId != pc.id) {
      return _refuse(session, RefusalReason.busy);
    }
    await _connect(session, pc, LinkMessageType.accepted);
  }

  Future<void> _beginPairing(
    PcSession session,
    PairRequestModel request,
  ) async {
    if (!_visible) return _refuse(session, RefusalReason.notVisible);
    if (_pairing != null) return _refuse(session, RefusalReason.busy);
    final nonce = LinkSecurity.randomBytes(LinkSecurity.nonceLength);
    _decode(request.commitment, LinkSecurity.digestLength);
    session
      ..publicKey = _decode(request.publicKey, LinkSecurity.publicKeyLength)
      ..request = request
      ..pairNonce = nonce
      ..pcId = request.pcId
      ..pcName = cleanDeviceName(request.name, fallback: 'PC')
      ..stage = PcSessionStage.committed;
    session.channel.send(
      LinkMessageType.pairNonce,
      NonceModel(nonce: base64.encode(nonce)).toJson(),
    );
  }

  Future<void> _showCode(PcSession session, NonceModel reveal) async {
    final request = session.request!;
    final pcNonce = _decode(reveal.nonce, LinkSecurity.nonceLength);
    final expected = LinkSecurity.commitment(
      phoneFingerprint: session.channel.phoneFingerprint,
      pcPublicKey: session.publicKey!,
      pcNonce: pcNonce,
    );
    if (!LinkSecurity.sameBytes(expected, base64.decode(request.commitment))) {
      return _failPairing(session);
    }
    session
      ..code = LinkSecurity.comparisonCode(
        phoneFingerprint: session.channel.phoneFingerprint,
        phoneId: _identity.id,
        pcId: request.pcId,
        pcPublicKey: session.publicKey!,
        pcNonce: pcNonce,
        phoneNonce: session.pairNonce!,
      )
      ..stage = PcSessionStage.comparing
      ..expireAfter(_timings.pairing, () => unawaited(_failPairing(session)));
    _publish();
  }

  Future<void> _finishPairingIfReady(PcSession session) async {
    if (session.stage != PcSessionStage.comparing ||
        !session.confirmedHere ||
        !session.confirmedThere) {
      return;
    }
    final pc = PairedPcModel(
      id: session.pcId!,
      name: session.pcName!,
      publicKey: session.request!.publicKey,
    );
    final updated = [..._paired.where((other) => other.id != pc.id), pc];
    await _devices.savePairedPcs(updated);
    _paired = updated;
    if (session.stage != PcSessionStage.comparing) return;
    await _connect(session, pc, LinkMessageType.pairDone);
    await setVisible(visible: false);
  }

  Future<void> _failPairing(PcSession session) async {
    if (session.stage == PcSessionStage.ended) return;
    await _refuse(session, RefusalReason.pairingFailed);
  }

  Future<void> _connect(
    PcSession session,
    PairedPcModel pc,
    String reply,
  ) async {
    final previous = _active;
    session
      ..clearDeadline()
      ..pcId = pc.id
      ..pcName = pc.name
      ..stage = PcSessionStage.connected;
    _active = session;
    _lastPcName = pc.name;
    session.channel.send(reply, AcceptedModel(name: _identity.name).toJson());
    if (previous != null && !identical(previous, session)) {
      await _refuse(previous, RefusalReason.busy);
    }
    _publish();
    unawaited(_announce());
  }

  Future<void> _refuse(PcSession session, RefusalReason reason) async {
    session.channel.send(
      LinkMessageType.refused,
      RefusedModel(reason: reason).toJson(),
    );
    await _end(session);
  }

  Future<void> _end(PcSession session) async {
    if (!_sessions.remove(session)) return;
    // Dropped attempts count as well. Otherwise a device in the middle could
    // work out the number early and start over until it happens to match.
    if (session.isPairing) _failedPairings++;
    session
      ..clearDeadline()
      ..stage = PcSessionStage.ended;
    final wasActive = identical(_active, session);
    if (wasActive) _active = null;
    await session.channel.close();
    _publish();
    if (_visible && _failedPairings >= LinkProtocol.maxPairingAttempts) {
      unawaited(setVisible(visible: false));
    } else if (wasActive) {
      unawaited(_announce());
    }
  }

  /// Runs one after another, so a quick on and off cannot end up reversed.
  Future<void> _announce() => _announcing = _announcing.then((_) async {
    if (_server == null) return;
    try {
      if (_active != null && !_visible) {
        await _announcer.stop();
      } else {
        await _announcer.announce(
          phoneId: _identity.id,
          port: port,
          name: _visible ? _identity.name : null,
        );
      }
    } on NetworkException {
      // Without announcements the address on the screen still works.
    }
  });

  void _publish() {
    if (!_status.isClosed && _server != null) _status.add(current);
  }

  Uint8List _decode(String text, int length) {
    final bytes = base64.decode(text);
    if (bytes.length != length) throw const FormatException('Wrong length');
    return bytes;
  }
}
