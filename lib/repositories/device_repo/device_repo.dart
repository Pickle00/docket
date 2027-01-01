import 'dart:convert';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/security/phone_certificate.dart';
import 'package:docket/core/services/device_name_service.dart';
import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/models/device_model/device_model.dart';

/// Keeps this device's own keys and the devices it has paired with.
class DeviceRepo {
  DeviceRepo({
    required SecureStoreService store,
    required DeviceNameService names,
  }) : _store = store,
       _names = names;

  final SecureStoreService _store;
  final DeviceNameService _names;

  static const String _phoneIdentityKey = 'phone_identity';
  static const String _pcIdentityKey = 'pc_identity';
  static const String _pairedPcsKey = 'paired_pcs';
  static const String _pairedPhonesKey = 'paired_phones';

  Future<PhoneIdentityModel> phoneIdentity() async {
    final saved = await _readMap(_phoneIdentityKey);
    if (saved != null) return _parse(() => PhoneIdentityModel.fromJson(saved));
    final certificate = PhoneCertificate.generate();
    final identity = PhoneIdentityModel(
      id: LinkSecurity.randomId(),
      name: cleanDeviceName(
        await _names.suggestedName(),
        fallback: 'Docket phone',
      ),
      certificatePem: certificate.certificatePem,
      privateKeyPem: certificate.privateKeyPem,
    );
    await savePhoneIdentity(identity);
    return identity;
  }

  Future<void> savePhoneIdentity(PhoneIdentityModel identity) =>
      _store.write(_phoneIdentityKey, jsonEncode(identity.toJson()));

  Future<PcIdentityModel> pcIdentity() async {
    final saved = await _readMap(_pcIdentityKey);
    if (saved != null) return _parse(() => PcIdentityModel.fromJson(saved));
    final identity = PcIdentityModel(
      id: LinkSecurity.randomId(),
      name: cleanDeviceName(await _names.suggestedName(), fallback: 'My PC'),
      keySeed: base64.encode(LinkSecurity.randomBytes(32)),
    );
    await _store.write(_pcIdentityKey, jsonEncode(identity.toJson()));
    return identity;
  }

  Future<List<PairedPcModel>> pairedPcs() =>
      _readList(_pairedPcsKey, PairedPcModel.fromJson);

  Future<void> savePairedPcs(List<PairedPcModel> pcs) => _store.write(
    _pairedPcsKey,
    jsonEncode([for (final pc in pcs) pc.toJson()]),
  );

  Future<List<PairedPhoneModel>> pairedPhones() =>
      _readList(_pairedPhonesKey, PairedPhoneModel.fromJson);

  Future<void> savePairedPhones(List<PairedPhoneModel> phones) => _store.write(
    _pairedPhonesKey,
    jsonEncode([for (final phone in phones) phone.toJson()]),
  );

  Future<Map<String, dynamic>?> _readMap(String key) async {
    final text = await _store.read(key);
    return text == null
        ? null
        : _parse(() => jsonDecode(text) as Map<String, dynamic>);
  }

  Future<List<T>> _readList<T>(
    String key,
    T Function(Map<String, dynamic> json) fromJson,
  ) async {
    final text = await _store.read(key);
    if (text == null) return [];
    return _parse(
      () => [
        for (final item in jsonDecode(text) as List<dynamic>)
          fromJson(item as Map<String, dynamic>),
      ],
    );
  }

  T _parse<T>(T Function() read) {
    try {
      return read();
    } catch (e) {
      throw StorageException(e.runtimeType.toString());
    }
  }
}
