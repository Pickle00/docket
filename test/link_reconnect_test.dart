import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/link_harness.dart';

void main() {
  late FakeLan lan;
  late PhoneDevice phone;
  late PcDevice pc;

  setUp(() async {
    lan = FakeLan();
    phone = PhoneDevice(lan);
    pc = PcDevice(lan);
    await phone.open();
    await pc.open();
    await pair(phone, pc);
  });
  tearDown(() async {
    await pc.app.stop();
    await phone.app.stop();
  });

  test('comes back after both apps restart, without being visible', () async {
    await pc.app.stop();
    await phone.until((s) => s.phase == PhoneLinkPhase.waiting);
    await phone.app.stop();
    await phone.open();
    await pc.open();
    await pc.untilPhase(DesktopLinkPhase.connected);
    expect(phone.app.current.visible, isFalse);
  });

  test('finds the phone at a new address and remembers it', () async {
    final before = pc.app.current.pairedPhones.single.port;
    await phone.app.stop();
    await pc.untilPhase(DesktopLinkPhase.reconnecting);
    await phone.open();
    expect(phone.app.port, isNot(before));
    await pc.untilPhase(DesktopLinkPhase.connected);
    expect(pc.app.current.pairedPhones.single.port, phone.app.port);
  });

  test('the phone stops announcing itself while connected', () async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(lan.heard, isEmpty);
    await pc.app.stop();
    await phone.until((s) => s.phase == PhoneLinkPhase.waiting);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(lan.heard.single.name, isNull);
  });

  test('stays disconnected after Disconnect, also after a restart', () async {
    await pc.app.disconnect();
    await phone.until((s) => s.phase == PhoneLinkPhase.waiting);
    await pc.app.stop();
    await pc.open();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    expect(pc.app.current.phase, DesktopLinkPhase.finding);
    final nearby = await pc.until((s) => s.nearby.isNotEmpty);
    await pc.app.connect(nearby.nearby.single);
    await pc.untilPhase(DesktopLinkPhase.connected);
    expect(pc.app.current.pairedPhones.single.autoConnect, isTrue);
  });

  test('refuses a phone whose certificate changed, then pairs again', () async {
    final old = await phone.devices.phoneIdentity();
    await phone.app.stop();
    phone.store = MemoryStore();
    final fresh = await phone.devices.phoneIdentity();
    await phone.devices.savePhoneIdentity(fresh.copyWith(id: old.id));
    await phone.open();
    await pc.untilPhase(DesktopLinkPhase.identityChanged);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(pc.app.current.phase, DesktopLinkPhase.identityChanged);
    expect(phone.app.current.phase, PhoneLinkPhase.waiting);
    await pc.app.pairAgain();
    await pair(phone, pc);
  });

  test('a phone that forgot this PC must be paired again', () async {
    await phone.app.forget(phone.app.current.pairedPcs.single.id);
    final status = await pc.until((s) => s.problem != null);
    expect(status.problem, DesktopLinkProblem.forgotten);
    expect(status.pairedPhones, isEmpty);
  });

  test('a second PC waits while the phone is busy', () async {
    final second = PcDevice(lan, name: 'Second PC');
    await second.open();
    await pair(phone, second);
    final waiting = await pc.until((s) => s.problem != null);
    expect(waiting.phase, DesktopLinkPhase.finding);
    expect(waiting.problem, DesktopLinkProblem.busy);
    pc.app.waitFor(pc.app.current.pairedPhones.single.id);
    await pc.until((s) => s.problem == DesktopLinkProblem.busy);
    expect(phone.app.current.pcName, 'Second PC');
    await second.app.stop();
    await pc.untilPhase(DesktopLinkPhase.connected);
    expect(phone.app.current.pcName, 'Test PC');
  });

  test('both sides notice a link that goes silent', () async {
    await pc.app.disconnect();
    final proxy = await SilentProxy.start(phone.app.port);
    final id = (await phone.devices.phoneIdentity()).id;
    await pc.app.connect(
      DiscoveredPhoneModel(id: id, host: '127.0.0.1', port: proxy.port),
    );
    await pc.untilPhase(DesktopLinkPhase.connected);
    await phone.until((s) => s.phase == PhoneLinkPhase.connected);
    proxy.freeze();
    final watch = Stopwatch()..start();
    await pc.until((s) => s.phase != DesktopLinkPhase.connected);
    // Three pings is the promise: 15 seconds with the real timing of 5.
    expect(watch.elapsed, lessThan(fastTimings.ping * 3.5));
    await pc.untilPhase(DesktopLinkPhase.connected);
    await proxy.stop();
  });
}
