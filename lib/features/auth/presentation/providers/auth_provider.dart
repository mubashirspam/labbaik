import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import 'auth_state.dart';

class AuthNotifier extends ChangeNotifier {
  final AuthRepository _authRepository;
  final TokenStorage _tokenStorage;

  AuthState _state = AuthState.initial();
  AuthState get state => _state;

  AuthNotifier(this._authRepository, this._tokenStorage) {
    _checkAuthStatus();
  }

  void _updateState(AuthState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> _checkAuthStatus() async {
    final hasToken = await _tokenStorage.hasAccessToken();
    if (hasToken) {
      final response = await _authRepository.getCurrentUser();
      if (response.isCompleted && response.data != null) {
        _updateState(_state.copyWith(currentUser: response.data));
      }
    }
  }

  Future<void> login({required String email, required String password}) async {
    _updateState(_state.copyWith(loginResponse: ApiResponse.loading()));

    final response = await _authRepository.login(
      email: email,
      password: password,
    );

    _updateState(
      _state.copyWith(currentUser: response.data, loginResponse: response),
    );
  }

  Future<void> register({
    required String email,
    required String password,
    String? name,
    String? phone,
  }) async {
    _updateState(_state.copyWith(registerResponse: ApiResponse.loading()));

    final response = await _authRepository.register(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );

    _updateState(
      _state.copyWith(currentUser: response.data, registerResponse: response),
    );
  }

  Future<void> logout() async {
    _updateState(_state.copyWith(logoutResponse: ApiResponse.loading()));

    final response = await _authRepository.logout();

    _updateState(_state.copyWith(clearUser: true, logoutResponse: response));
  }

  Future<void> refreshUser() async {
    final response = await _authRepository.getCurrentUser();
    if (response.isCompleted && response.data != null) {
      _updateState(_state.copyWith(currentUser: response.data));
    } else {
      _updateState(_state.copyWith(clearUser: true));
    }
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  }) async {
    _updateState(_state.copyWith(profileUpdateResponse: ApiResponse.loading()));

    final response = await _authRepository.updateProfile(
      name: name,
      phone: phone,
      avatar: avatar,
    );

    _updateState(
      _state.copyWith(
        currentUser: response.data,
        clearUser: response.isError && response.error?.isUnauthorized == true,
        profileUpdateResponse: response,
      ),
    );
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    _updateState(
      _state.copyWith(passwordChangeResponse: ApiResponse.loading()),
    );

    final response = await _authRepository.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );

    _updateState(
      _state.copyWith(
        clearUser: response.isError && response.error?.isUnauthorized == true,
        passwordChangeResponse: response,
      ),
    );

    if (response.isError) {
      throw Exception(response.error?.message ?? 'Password change failed');
    }
  }

  Future<ApiResponse<void>> forgotPassword(String email) async {
    return await _authRepository.forgotPassword(email);
  }

  Future<ApiResponse<void>> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    return await _authRepository.resetPassword(
      token: token,
      newPassword: newPassword,
    );
  }

  Future<ApiResponse<bool>> verifyEmail(String token) async {
    return await _authRepository.verifyEmail(token);
  }

  Future<ApiResponse<void>> resendVerificationEmail() async {
    return await _authRepository.resendVerificationEmail();
  }
}

final authNotifierProvider = Provider<AuthNotifier>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  return AuthNotifier(authRepository, tokenStorage);
});

final authProvider = Provider<AuthNotifier>(
  (ref) => ref.watch(authNotifierProvider),
);

final currentUserProvider = Provider((ref) {
  return ref.watch(authProvider).state.currentUser;
});

final isAuthenticatedProvider = Provider((ref) {
  return ref.watch(authProvider).state.isAuthenticated;
});

final isLoadingProvider = Provider((ref) {
  return ref.watch(authProvider).state.isLoading;
});

final loginResponseProvider = Provider((ref) {
  return ref.watch(authProvider).state.loginResponse;
});

final registerResponseProvider = Provider((ref) {
  return ref.watch(authProvider).state.registerResponse;
});

final logoutResponseProvider = Provider((ref) {
  return ref.watch(authProvider).state.logoutResponse;
});

final profileUpdateResponseProvider = Provider((ref) {
  return ref.watch(authProvider).state.profileUpdateResponse;
});
