import '../../../../core/network/api_response.dart';



class AuthState {
  final bool rememberMe;
  final bool isLoggedIn;
  final (String, String)? rememberMeCredentials;
  final ApiResponse<void> logoutResponse;
  final ApiResponse<void> passwordChangeResponse;

  const AuthState({
    this.rememberMe = false,
    this.rememberMeCredentials,
    this.isLoggedIn = false,
    required this.logoutResponse,
    required this.passwordChangeResponse,
  });

  factory AuthState.initial() {
    return AuthState(
      rememberMeCredentials: null,
      isLoggedIn: false,
      rememberMe: false,
      logoutResponse: ApiResponse.initial(),
      passwordChangeResponse: ApiResponse.initial(),
    );
  }

  AuthState copyWith({
    bool? isLoggedIn,
    bool? rememberMe,
    (String, String)? rememberMeCredentials,
    ApiResponse<void>? logoutResponse,
    ApiResponse<void>? passwordChangeResponse,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      rememberMe: rememberMe ?? this.rememberMe,
      rememberMeCredentials: rememberMeCredentials ?? this.rememberMeCredentials,
      logoutResponse: logoutResponse ?? this.logoutResponse,
      passwordChangeResponse: passwordChangeResponse ?? this.passwordChangeResponse,
    );
  }

  bool get isAuthenticated => isLoggedIn;
  bool get isLoading =>
      logoutResponse.isLoading ||
      passwordChangeResponse.isLoading;
}
