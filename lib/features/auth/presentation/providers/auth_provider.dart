

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import 'auth_state.dart';

class AuthNotifier extends Notifier<AuthState> {
  AuthRepository get _authRepository => ref.read(authRepositoryProvider);
  TokenStorage get _tokenStorage => ref.read(tokenStorageProvider);

  @override
  AuthState build() {
    Future.microtask(_checkAuthStatus);
    return AuthState.initial();
  }

  Future<void> _checkAuthStatus() async {
    final token = await _tokenStorage.getAccessToken();
    if (token == null) return;
    state = state.copyWith(isLoggedIn: true);
  }

  void setLoggedIn(bool value) {
    state = state.copyWith(isLoggedIn: value);
  }

  Future<void> checkRememberMe() async {
    final rememberMe = await _tokenStorage.getRememberMe();
    if (rememberMe == null) return;
    state = state.copyWith(rememberMe: true, rememberMeCredentials: rememberMe);
  }

  Future<void> logout() async {
    state = state.copyWith(logoutResponse: ApiResponse.loading());

    await _tokenStorage.deleteTokens();


    state = state.copyWith(
      
      isLoggedIn: false,
      logoutResponse: ApiResponse.completed(null),
    );
  }



  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    state = state.copyWith(passwordChangeResponse: ApiResponse.loading());

    final response = await _authRepository.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );

    state = state.copyWith(
     
      passwordChangeResponse: response,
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

  Future<ApiResponse<void>> signInWithGoogle() async {
    final response = await _authRepository.signInWithGoogle();

    if (response.isCompleted && response.data != null) {
      state = state.copyWith(isLoggedIn: true);
      return ApiResponse.completed(null);
    } else {
      return ApiResponse.error(
        response.error ?? ApiError.server('Google sign-in failed'),
      );
    }
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

final authProvider = authNotifierProvider;

final authStateProvider = authNotifierProvider;



final isAuthenticatedProvider = Provider((ref) {
  return ref.watch(authNotifierProvider).isAuthenticated;
});

final isLoadingProvider = Provider((ref) {
  return ref.watch(authNotifierProvider).isLoading;
});

final logoutResponseProvider = Provider((ref) {
  return ref.watch(authNotifierProvider).logoutResponse;
});


