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

  Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(
      key: SecureStorageKeys.refreshToken,
      value: token,
    );
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: SecureStorageKeys.refreshToken);
  }

  Future<void> deleteTokens() async {
    await _secureStorage.delete(key: SecureStorageKeys.accessToken);
    await _secureStorage.delete(key: SecureStorageKeys.refreshToken);
  }

  Future<bool> hasAccessToken() async {
    return await _secureStorage.containsKey(key: SecureStorageKeys.accessToken);
  }
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return TokenStorage(secureStorage);
});
