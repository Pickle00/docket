import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart' hide Hash;

/// The cryptographic steps of pairing and reconnecting.
///
/// Pairing is numeric comparison, as in Bluetooth: the PC first commits to a
/// random value, the phone answers with its own, and only then does the PC
/// reveal the first one. A device in the middle has to commit before it can
/// know the number, so it has one chance in a million of matching both screens.
abstract final class LinkSecurity {
  static const int nonceLength = 32;
  static const int publicKeyLength = 32;
  static const int digestLength = 32;
  static const int signatureLength = 64;

  static final Random _random = Random.secure();
  static final Ed25519 _ed25519 = Ed25519();

  static Uint8List randomBytes(int length) => Uint8List.fromList(
    List<int>.generate(length, (_) => _random.nextInt(256)),
  );

  static String randomId() => hex(randomBytes(16));

  static String hex(List<int> bytes) =>
      bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();

  static String fingerprint(List<int> certificateDer) =>
      sha256.convert(certificateDer).toString();

  static Uint8List commitment({
    required String phoneFingerprint,
    required Uint8List pcPublicKey,
    required Uint8List pcNonce,
  }) => _digest('docket-pair-commit-v1', [
    utf8.encode(phoneFingerprint),
    pcPublicKey,
    pcNonce,
  ]);

  static String comparisonCode({
    required String phoneFingerprint,
    required String phoneId,
    required String pcId,
    required Uint8List pcPublicKey,
    required Uint8List pcNonce,
    required Uint8List phoneNonce,
  }) {
    final digest = _digest('docket-pair-code-v1', [
      utf8.encode(phoneFingerprint),
      utf8.encode(phoneId),
      utf8.encode(pcId),
      pcPublicKey,
      pcNonce,
      phoneNonce,
    ]);
    // 48 bits keep the bias of the modulo far below one in a million.
    final value = digest.take(6).fold<int>(0, (sum, byte) => sum * 256 + byte);
    return (value % 1000000).toString().padLeft(6, '0');
  }

  static Future<Uint8List> publicKeyOf(Uint8List seed) async {
    final pair = await _ed25519.newKeyPairFromSeed(seed);
    return Uint8List.fromList((await pair.extractPublicKey()).bytes);
  }

  /// Proves the PC's identity for this one connection to this one phone.
  static Future<Uint8List> signLogin({
    required Uint8List seed,
    required String phoneFingerprint,
    required String pcId,
    required Uint8List phoneNonce,
  }) async {
    final signature = await _ed25519.sign(
      _loginPayload(phoneFingerprint, pcId, phoneNonce),
      keyPair: await _ed25519.newKeyPairFromSeed(seed),
    );
    return Uint8List.fromList(signature.bytes);
  }

  static Future<bool> verifyLogin({
    required Uint8List signature,
    required Uint8List pcPublicKey,
    required String phoneFingerprint,
    required String pcId,
    required Uint8List phoneNonce,
  }) => _ed25519.verify(
    _loginPayload(phoneFingerprint, pcId, phoneNonce),
    signature: Signature(
      signature,
      publicKey: SimplePublicKey(pcPublicKey, type: KeyPairType.ed25519),
    ),
  );

  static bool sameBytes(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var difference = 0;
    for (var i = 0; i < a.length; i++) {
      difference |= a[i] ^ b[i];
    }
    return difference == 0;
  }

  static Uint8List _loginPayload(
    String phoneFingerprint,
    String pcId,
    Uint8List phoneNonce,
  ) => _digest('docket-login-v1', [
    utf8.encode(phoneFingerprint),
    utf8.encode(pcId),
    phoneNonce,
  ]);

  /// Every part carries its length, so parts cannot be shifted into each other.
  static Uint8List _digest(String label, List<List<int>> parts) {
    final builder = BytesBuilder();
    for (final part in [utf8.encode(label), ...parts]) {
      final length = ByteData(4)..setUint32(0, part.length);
      builder
        ..add(length.buffer.asUint8List())
        ..add(part);
    }
    return Uint8List.fromList(sha256.convert(builder.takeBytes()).bytes);
  }
}
