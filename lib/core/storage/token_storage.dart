import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'secure_storage.dart';
import '../constants/secure_storage_keys.dart';

class TokenStorage {
  final SecureStorage _secureStorage;

  TokenStorage(this._secureStorage);

  Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(
      key: SecureStorageKeys.accessToken,
      value: token,
    );
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: SecureStorageKeys.accessToken);
  }

  Future<void> saveUserId(String id) async {
    await _secureStorage.write(key: SecureStorageKeys.userId, value: id);
  }

  Future<String?> getUserId() async {
    return await _secureStorage.read(key: SecureStorageKeys.userId);
  }

  Future<void> saveUserEmail(String email) async {
    await _secureStorage.write(key: SecureStorageKeys.userEmail, value: email);
  }

  Future<String?> getUserEmail() async {
    return await _secureStorage.read(key: SecureStorageKeys.userEmail);
  }

  Future<void> deleteTokens() async {
    await _secureStorage.delete(key: SecureStorageKeys.accessToken);
    await _secureStorage.delete(key: SecureStorageKeys.userId);
    await _secureStorage.delete(key: SecureStorageKeys.userEmail);
  }

  Future<bool> hasAccessToken() async {
    return await _secureStorage.containsKey(key: SecureStorageKeys.accessToken);
  }

  Future<void> saveRememberMe(String email, String password) async {
    await _secureStorage.write(
      key: SecureStorageKeys.rememberMe,
      value: '$email|$password',
    );
  }

  Future<(String, String)?> getRememberMe() async {
    final value = await _secureStorage.read(key: SecureStorageKeys.rememberMe);
    if (value == null) return null;
    final parts = value.split('|');
    return (parts[0], parts[1]);
  }

  Future<void> deleteRememberMe() async {
    await _secureStorage.delete(key: SecureStorageKeys.rememberMe);
  }
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return TokenStorage(secureStorage);
});
