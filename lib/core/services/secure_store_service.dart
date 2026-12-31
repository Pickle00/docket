import 'package:docket/core/errors/app_exceptions.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Small encrypted key-value storage: Keychain on iOS, Keystore on Android,
/// and Windows' own data protection on the PC.
abstract interface class SecureStoreService {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
}

class DeviceSecureStoreService implements SecureStoreService {
  DeviceSecureStoreService({required String prefix}) : _prefix = prefix;

  final String _prefix;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: '$_prefix$key');
    } catch (e) {
      throw StorageException(e.runtimeType.toString());
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: '$_prefix$key', value: value);
    } catch (e) {
      throw StorageException(e.runtimeType.toString());
    }
  }
}
