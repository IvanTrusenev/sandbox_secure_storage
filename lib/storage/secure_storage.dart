import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage._() {
    _storage = const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
        synchronizable: false,
      ),
    );
  }

  static SecureStorage? _instance;

  static SecureStorage get instance {
    _instance ??= SecureStorage._();
    return _instance!;
  }

  late final FlutterSecureStorage _storage;

  static const _secretKey = 'secret_key';

  Future<String?> readSecret() async => await _storage.read(key: _secretKey);

  Future<void> writeSecret(String value) async =>
      await _storage.write(key: _secretKey, value: value);

  Future<void> deleteSecret() async => await _storage.delete(key: _secretKey);
}
