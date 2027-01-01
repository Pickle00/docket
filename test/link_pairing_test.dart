import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:docket/core/network/link_channel.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/link_transport.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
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
  });
  tearDown(() async {
    await pc.app.stop();
    await phone.app.stop();
  });

  /// A stranger that speaks the protocol by hand.
  Future<LinkChannel> stranger() => LinkDialer.dial(
    host: '127.0.0.1',
    port: phone.app.port,
    timings: fastTimings,
  );
  Future<RefusalReason> refusal(Stream<LinkMessageModel> messages) async =>
      RefusedModel.fromJson(
        (await messages.firstWhere((m) => m.type == 'refused')).data,
      ).reason;
  Map<String, dynamic> request() => PairRequestModel(
    pcId: 'stranger',
    name: 'Stranger',
    publicKey: base64.encode(LinkSecurity.randomBytes(32)),
    commitment: base64.encode(LinkSecurity.randomBytes(32)),
  ).toJson();

  test('both screens show the same number and then connect', () async {
    await phone.app.setVisible(visible: true);
    final found = await pc.until((s) => s.nearby.isNotEmpty);
    expect(found.nearby.single.name, 'Test phone');
    await pc.app.connect(found.nearby.single);
    final onPc = await pc.untilPhase(DesktopLinkPhase.comparing);
    final onPhone = await phone.until((s) => s.code != null);
    expect(onPc.code, onPhone.code);
    expect(onPhone.pcName, 'Test PC');

    pc.app.confirmCode();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(phone.app.current.pairedPcs, isEmpty, reason: 'phone not confirmed');
    expect(pc.app.current.pairedPhones, isEmpty);

    phone.app.confirmCode();
    await pc.untilPhase(DesktopLinkPhase.connected);
    final done = await phone.until((s) => !s.visible);
    expect(done.phase, PhoneLinkPhase.connected);
    expect(done.pairedPcs.single.name, 'Test PC');
    expect(pc.app.current.pairedPhones.single.name, 'Test phone');
  });

  test(
    'a phone that is not visible hides its name and refuses to pair',
    () async {
      final found = await pc.until((s) => s.nearby.isNotEmpty);
      expect(found.nearby.single.name, isNull);
      final channel = await stranger();
      final messages = channel.messages.asBroadcastStream();
      final hello = await messages.first;
      expect(jsonEncode(hello.data), isNot(contains('Test phone')));
      final answer = refusal(messages);
      channel.send('pair_request', request());
      expect(await answer, RefusalReason.notVisible);
    },
  );

  test('an unpaired PC and a stolen PC id are refused', () async {
    await pair(phone, pc);
    for (final id in ['nobody', phone.app.current.pairedPcs.single.id]) {
      final channel = await stranger();
      final messages = channel.messages.asBroadcastStream();
      final hello = HelloModel.fromJson((await messages.first).data);
      final answer = refusal(messages);
      final signature = await LinkSecurity.signLogin(
        seed: LinkSecurity.randomBytes(32),
        phoneFingerprint: channel.phoneFingerprint,
        pcId: id,
        phoneNonce: base64.decode(hello.nonce),
      );
      channel.send(
        'auth',
        AuthModel(pcId: id, signature: base64.encode(signature)).toJson(),
      );
      expect(await answer, RefusalReason.notPaired);
    }
    expect(phone.app.current.phase, PhoneLinkPhase.connected);
    expect(pc.app.current.phase, DesktopLinkPhase.connected);
  });

  test('saying the numbers differ cancels on both sides', () async {
    await phone.app.setVisible(visible: true);
    final found = await pc.until((s) => s.nearby.isNotEmpty);
    await pc.app.connect(found.nearby.single);
    await phone.until((s) => s.phase == PhoneLinkPhase.comparing);
    pc.app.confirmCode();
    await phone.app.rejectCode();
    final after = await pc.until((s) => s.problem != null);
    expect(after.problem, DesktopLinkProblem.pairingFailed);
    expect(after.pairedPhones, isEmpty);
    expect(phone.app.current.pairedPcs, isEmpty);
    expect(phone.app.current.visible, isTrue);
  });

  test('five attempts turn visibility off, even when dropped early', () async {
    await phone.app.setVisible(visible: true);
    for (var i = 0; i < LinkProtocol.maxPairingAttempts; i++) {
      expect(phone.app.current.visible, isTrue, reason: 'attempt $i');
      final channel = await stranger();
      final messages = channel.messages.asBroadcastStream();
      await messages.first;
      final nonce = messages.firstWhere((m) => m.type == 'pair_nonce');
      channel.send('pair_request', request());
      await nonce;
      await channel.close();
      await Future<void>.delayed(const Duration(milliseconds: 150));
    }
    await phone.until((s) => !s.visible);
  });

  test('a changed random value after the commitment is refused', () async {
    await phone.app.setVisible(visible: true);
    final channel = await stranger();
    final messages = channel.messages.asBroadcastStream();
    await messages.first;
    final nonce = messages.firstWhere((m) => m.type == 'pair_nonce');
    final answer = refusal(messages);
    channel.send('pair_request', request());
    await nonce;
    channel.send(
      'pair_reveal',
      NonceModel(nonce: base64.encode(LinkSecurity.randomBytes(32))).toJson(),
    );
    expect(await answer, RefusalReason.pairingFailed);
    expect(phone.app.current.code, isNull);
  });

  test('oversized, broken and too many messages end the connection', () async {
    await pair(phone, pc);
    final attacks = <void Function(LinkChannel)>[
      (c) => c.send('auth', {'x': 'a' * (LinkProtocol.maxTextBytes + 1)}),
      (c) => c.send('auth', {'pcId': 7}),
      (c) => c.send('pair_confirm'),
      (c) {
        for (var i = 0; i < 60; i++) {
          c.send('made_up');
        }
      },
    ];
    for (final attack in attacks) {
      final channel = await stranger();
      channel.messages.listen(null);
      attack(channel);
      await channel.done.timeout(const Duration(seconds: 2));
    }
    expect(phone.app.current.phase, PhoneLinkPhase.connected);
    expect(pc.app.current.phase, DesktopLinkPhase.connected);
  });

  test('unknown message types are ignored', () async {
    final channel = await stranger();
    channel.messages.listen(null);
    channel.send('from_the_future', {'a': 1});
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(channel.isClosed, isFalse);
    await channel.close();
  });

  test('websites and unencrypted connections are turned away', () async {
    final client = HttpClient()..badCertificateCallback = (_, _, _) => true;
    final uri = Uri.parse('https://127.0.0.1:${phone.app.port}/docket');
    final request = await client.getUrl(uri);
    request.headers
      ..set('Connection', 'Upgrade')
      ..set('Upgrade', 'websocket')
      ..set('Sec-WebSocket-Key', base64.encode(List.filled(16, 1)))
      ..set('Sec-WebSocket-Version', '13')
      ..set('Origin', 'https://example.com');
    expect((await request.close()).statusCode, 404);
    await expectLater(
      WebSocket.connect('ws://127.0.0.1:${phone.app.port}/docket'),
      throwsA(anything),
    );
    client.close(force: true);
  });
}
