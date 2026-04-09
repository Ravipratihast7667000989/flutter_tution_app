import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();

  Future<void> setBiometricEnabled(bool value) async {
    await _storage.write(
        key: "biometric_enabled",
        value: value.toString());
  }
  Future<bool> isBiometricEnabled() async {
    String? value =
    await _storage.read(key: "biometric_enabled");
    return value == "true";
  }
}