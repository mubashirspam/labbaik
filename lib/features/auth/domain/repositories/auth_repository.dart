import 'package:labbaik/core/core.dart';

import '../entities/user.dart';
import '../entities/auth_tokens.dart';

abstract class AuthRepository {
  Future<ApiResponse<User>> login({
    required String email,
    required String password,
  });

  Future<ApiResponse<User>> register({
    required String email,
    required String password,
    String? name,
    String? phone,
  });

  Future<ApiResponse<void>> logout();

  Future<ApiResponse<User>> getCurrentUser();

  Future<ApiResponse<AuthTokens>> refreshToken(String refreshToken);

  Future<ApiResponse<void>> forgotPassword(String email);

  Future<ApiResponse<void>> resetPassword({
    required String token,
    required String newPassword,
  });

  Future<ApiResponse<User>> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  });

  Future<ApiResponse<void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<ApiResponse<bool>> verifyEmail(String token);

  Future<ApiResponse<void>> resendVerificationEmail();
}
