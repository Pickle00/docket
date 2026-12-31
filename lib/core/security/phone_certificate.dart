import 'package:basic_utils/basic_utils.dart';
import 'package:docket/core/security/link_security.dart';

/// The phone's own TLS certificate. Nobody signs it; the PC remembers it.
class PhoneCertificate {
  const PhoneCertificate({
    required this.certificatePem,
    required this.privateKeyPem,
  });

  final String certificatePem;
  final String privateKeyPem;

  static const int _validDays = 365 * 20;

  factory PhoneCertificate.generate() {
    final pair = CryptoUtils.generateEcKeyPair();
    final privateKey = pair.privateKey as ECPrivateKey;
    final csr = X509Utils.generateEccCsrPem(
      const {'CN': 'Docket'},
      privateKey,
      pair.publicKey as ECPublicKey,
    );
    return PhoneCertificate(
      certificatePem: X509Utils.generateSelfSignedCertificate(
        privateKey,
        csr,
        _validDays,
      ),
      privateKeyPem: CryptoUtils.encodeEcPrivateKeyToPem(privateKey),
    );
  }

  static String fingerprintOf(String certificatePem) =>
      LinkSecurity.fingerprint(
        CryptoUtils.getBytesFromPEMString(certificatePem),
      );
}
