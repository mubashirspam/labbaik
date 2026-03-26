import '../../../../core/network/api_response.dart';
import '../../domain/entities/user.dart';

class AuthState {
  final User? currentUser;
  final ApiResponse<User> loginResponse;
  final ApiResponse<User> registerResponse;
  final ApiResponse<void> logoutResponse;
  final ApiResponse<User> profileUpdateResponse;
  final ApiResponse<void> passwordChangeResponse;

  const AuthState({
    this.currentUser,
    required this.loginResponse,
    required this.registerResponse,
    required this.logoutResponse,
    required this.profileUpdateResponse,
    required this.passwordChangeResponse,
  });

  factory AuthState.initial() {
    return AuthState(
      currentUser: null,
      loginResponse: ApiResponse.initial(),
      registerResponse: ApiResponse.initial(),
      logoutResponse: ApiResponse.initial(),
      profileUpdateResponse: ApiResponse.initial(),
      passwordChangeResponse: ApiResponse.initial(),
    );
  }

  AuthState copyWith({
    User? currentUser,
    bool clearUser = false,
    ApiResponse<User>? loginResponse,
    ApiResponse<User>? registerResponse,
    ApiResponse<void>? logoutResponse,
    ApiResponse<User>? profileUpdateResponse,
    ApiResponse<void>? passwordChangeResponse,
  }) {
    return AuthState(
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
      loginResponse: loginResponse ?? this.loginResponse,
      registerResponse: registerResponse ?? this.registerResponse,
      logoutResponse: logoutResponse ?? this.logoutResponse,
      profileUpdateResponse:
          profileUpdateResponse ?? this.profileUpdateResponse,
      passwordChangeResponse:
          passwordChangeResponse ?? this.passwordChangeResponse,
    );
  }

  bool get isAuthenticated => currentUser != null;
  bool get isLoading =>
      loginResponse.isLoading ||
      registerResponse.isLoading ||
      logoutResponse.isLoading ||
      profileUpdateResponse.isLoading ||
      passwordChangeResponse.isLoading;
}
