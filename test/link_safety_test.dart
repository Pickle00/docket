import 'dart:convert';
import 'dart:typed_data';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/frame_guard.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:flutter_test/flutter_test.dart';

List<int> frame(int opcode, int length, {bool fin = true, bool body = true}) {
  final head = <int>[(fin ? 0x80 : 0) | opcode];
  if (length < 126) {
    head.add(length);
  } else if (length < 65536) {
    head.addAll([126, length >> 8, length & 0xff]);
  } else {
    final size = ByteData(8)..setUint64(0, length);
    head.addAll([127, ...size.buffer.asUint8List()]);
  }
  return [...head, if (body) ...List.filled(length, 0x61)];
}

void main() {
  group('Message size guard', () {
    test('lets normal messages through, even one byte at a time', () {
      final guard = FrameGuard(maxTextBytes: 1000, maxBinaryBytes: 70000);
      final data = [
        ...frame(1, 5),
        ...frame(9, 4),
        ...frame(1, 900),
        ...frame(2, 66000),
        ...frame(1, 0),
        ...frame(1, 1000),
      ];
      expect(data.every((byte) => guard.accept([byte])), isTrue);
    });
    test('stops a message at its header, before the content arrives', () {
      expect(
        FrameGuard(maxTextBytes: 1000).accept(frame(1, 1001, body: false)),
        isFalse,
      );
      expect(FrameGuard().accept(frame(2, 1 << 40, body: false)), isFalse);
    });
    test('adds up a message sent in pieces', () {
      final guard = FrameGuard(maxTextBytes: 1000);
      expect(guard.accept(frame(1, 600, fin: false)), isTrue);
      expect(guard.accept(frame(0, 600)), isFalse);
    });
    test('refuses compressed messages', () {
      expect(FrameGuard().accept([0xC1, 0x05]), isFalse);
    });
  });

  group('Pairing number', () {
    final key = Uint8List(32)..[0] = 1;
    final a = Uint8List(32)..[0] = 2;
    final b = Uint8List(32)..[0] = 3;
    String code({String fingerprint = 'f1', Uint8List? pcKey}) =>
        LinkSecurity.comparisonCode(
          phoneFingerprint: fingerprint,
          phoneId: 'phone',
          pcId: 'pc',
          pcPublicKey: pcKey ?? key,
          pcNonce: a,
          phoneNonce: b,
        );
    test('always has six digits and repeats for the same devices', () {
      expect(code(), matches(RegExp(r'^\d{6}$')));
      expect(code(), code());
    });
    test('differs when either device was swapped', () {
      expect(code(fingerprint: 'f2'), isNot(code()));
      expect(code(pcKey: b), isNot(code()));
    });
  });

  test(
    'a login only works for the phone and connection it was made for',
    () async {
      final seed = LinkSecurity.randomBytes(32);
      final nonce = LinkSecurity.randomBytes(32);
      final signature = await LinkSecurity.signLogin(
        seed: seed,
        phoneFingerprint: 'f1',
        pcId: 'pc',
        phoneNonce: nonce,
      );
      Future<bool> check(String fingerprint, Uint8List n) async =>
          LinkSecurity.verifyLogin(
            signature: signature,
            pcPublicKey: await LinkSecurity.publicKeyOf(seed),
            phoneFingerprint: fingerprint,
            pcId: 'pc',
            phoneNonce: n,
          );
      expect(await check('f1', nonce), isTrue);
      expect(await check('f2', nonce), isFalse);
      expect(await check('f1', LinkSecurity.randomBytes(32)), isFalse);
    },
  );

  test('typed addresses are checked', () {
    expect(parsePhoneAddress(' 192.168.1.24 '), (
      host: '192.168.1.24',
      port: 47800,
    ));
    expect(parsePhoneAddress('10.0.0.2:5000').port, 5000);
    for (final bad in ['', 'phone', '1.2.3', '1.2.3.4:0', '1.2.3.4:x', '::1']) {
      expect(
        () => parsePhoneAddress(bad),
        throwsA(isA<InvalidAddressException>()),
        reason: bad,
      );
    }
  });

  test('names from other devices are cleaned', () {
    expect(cleanDeviceName('My\n\u202EPC ', fallback: 'x'), 'My PC');
    expect(cleanDeviceName('  ', fallback: 'x'), 'x');
    expect(cleanDeviceName('a' * 500, fallback: 'x').length, 40);
    expect(utf8.encode(cleanDeviceName('😀' * 60, fallback: 'x')).length, 160);
  });
}
