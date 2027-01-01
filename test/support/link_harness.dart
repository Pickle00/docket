import 'dart:async';
import 'dart:io';

import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/phone_discovery.dart';
import 'package:docket/core/services/device_name_service.dart';
import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/repositories/desktop_link_repo/desktop_link_repo.dart';
import 'package:docket/repositories/device_repo/device_repo.dart';
import 'package:docket/repositories/phone_link_repo/phone_link_repo.dart';

const LinkTimings fastTimings = LinkTimings(
  ping: Duration(milliseconds: 300),
  connect: Duration(seconds: 2),
  handshake: Duration(seconds: 3),
  pairing: Duration(seconds: 5),
  retries: [Duration(milliseconds: 200)],
  slowRetry: Duration(milliseconds: 400),
);

class MemoryStore implements SecureStoreService {
  final Map<String, String> values = {};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

class FixedName extends DeviceNameService {
  FixedName(this.name);
  final String name;
  @override
  Future<String> suggestedName() async => name;
}

/// Stands in for mDNS. The connections themselves are real TLS on localhost.
class FakeLan {
  final Map<Object, DiscoveredPhoneModel> _announced = {};
  final Set<FakeFinder> _finders = {};

  List<DiscoveredPhoneModel> get heard => _announced.values.toList();

  void put(Object who, DiscoveredPhoneModel? phone) {
    phone == null ? _announced.remove(who) : _announced[who] = phone;
    for (final finder in _finders) {
      finder.publish();
    }
  }
}

class FakeAnnouncer implements PhoneAnnouncer {
  FakeAnnouncer(this.lan);
  final FakeLan lan;
  @override
  Future<void> announce({
    required String phoneId,
    required int port,
    String? name,
  }) async => lan.put(
    this,
    DiscoveredPhoneModel(
      id: phoneId,
      host: '127.0.0.1',
      port: port,
      name: name,
    ),
  );
  @override
  Future<void> stop() async => lan.put(this, null);
}

class FakeFinder implements PhoneFinder {
  FakeFinder(this.lan);
  final FakeLan lan;
  final StreamController<List<DiscoveredPhoneModel>> _controller =
      StreamController.broadcast();
  @override
  Stream<List<DiscoveredPhoneModel>> get phones => _controller.stream;
  @override
  Future<void> start() async {
    lan._finders.add(this);
    publish();
  }

  @override
  Future<void> stop() async => lan._finders.remove(this);
  void publish() => _controller.add(lan.heard);
}

/// Keeps a device's storage, so that its app can be closed and opened again.
class PhoneDevice {
  PhoneDevice(this.lan, {this.name = 'Test phone'});
  final FakeLan lan;
  final String name;
  MemoryStore store = MemoryStore();
  late PhoneLinkRepo app;

  DeviceRepo get devices => DeviceRepo(store: store, names: FixedName(name));

  Future<void> open({LinkTimings timings = fastTimings}) async {
    app = PhoneLinkRepo(
      devices: devices,
      announcer: FakeAnnouncer(lan),
      timings: timings,
      port: 0,
    );
    await app.start();
  }

  Future<PhoneLinkStatusModel> until(
    bool Function(PhoneLinkStatusModel status) test,
  ) => _until(() => app.current, app.status, test);
}

class PcDevice {
  PcDevice(this.lan, {this.name = 'Test PC'});
  final FakeLan lan;
  final String name;
  MemoryStore store = MemoryStore();
  late DesktopLinkRepo app;

  Future<void> open({LinkTimings timings = fastTimings}) async {
    app = DesktopLinkRepo(
      devices: DeviceRepo(store: store, names: FixedName(name)),
      finder: FakeFinder(lan),
      timings: timings,
    );
    await app.start();
  }

  Future<DesktopLinkStatusModel> until(
    bool Function(DesktopLinkStatusModel status) test,
  ) => _until(() => app.current, app.status, test);

  Future<DesktopLinkStatusModel> untilPhase(DesktopLinkPhase phase) =>
      until((status) => status.phase == phase);
}

Future<T> _until<T>(
  T Function() current,
  Stream<T> changes,
  bool Function(T value) test,
) async {
  if (test(current())) return current();
  return changes
      .firstWhere(test)
      .timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw TimeoutException('Still at ${current()}'),
      );
}

/// Pairs both devices the way two people pressing "They match" would.
Future<void> pair(PhoneDevice phone, PcDevice pc) async {
  await phone.app.setVisible(visible: true);
  final id = (await phone.devices.phoneIdentity()).id;
  final found = await pc.until(
    (status) => status.nearby.any((p) => p.id == id && p.name != null),
  );
  await pc.app.connect(found.nearby.firstWhere((p) => p.id == id));
  await pc.untilPhase(DesktopLinkPhase.comparing);
  await phone.until((status) => status.phase == PhoneLinkPhase.comparing);
  pc.app.confirmCode();
  phone.app.confirmCode();
  await pc.untilPhase(DesktopLinkPhase.connected);
  await phone.until((status) => status.phase == PhoneLinkPhase.connected);
}

/// Passes bytes along until [freeze], like a Wi-Fi link that goes silent.
class SilentProxy {
  SilentProxy._(this._server, this._targetPort) {
    _server.listen(_onSocket);
  }
  final ServerSocket _server;
  final int _targetPort;
  bool _frozen = false;
  int get port => _server.port;

  static Future<SilentProxy> start(int targetPort) async => SilentProxy._(
    await ServerSocket.bind(InternetAddress.loopbackIPv4, 0),
    targetPort,
  );

  void freeze() => _frozen = true;

  Future<void> _onSocket(Socket near) async {
    final far = await Socket.connect('127.0.0.1', _targetPort);
    void link(Socket from, Socket to) => from.listen(
      (data) => _frozen ? null : to.add(data),
      onError: (Object _) {},
      onDone: () => _frozen ? null : to.destroy(),
    );
    near.done.ignore();
    far.done.ignore();
    link(near, far);
    link(far, near);
  }

  Future<void> stop() => _server.close();
}
