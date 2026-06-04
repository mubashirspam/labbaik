import 'package:labbaik/core/core.dart';
import '../entities/entities.dart';

abstract class AuthRepository {
  Future<ApiResponse<Login>> login({
    required String email,
    required String password,
  });

  Future<ApiResponse<Register>> register({
    required String email,
    required String password,
  });

  Future<ApiResponse<void>> logout();

  Future<ApiResponse<User>> getCurrentUser();

  Future<ApiResponse<String>> forgotPassword(String email);

  Future<ApiResponse<void>> resetPassword({
    required String userId,
    required String newPassword,
  });

  Future<ApiResponse<User>> updateProfile(UpdateProfilePayload payload);

  Future<ApiResponse<void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<ApiResponse<bool>> verifyEmail(String token);

  Future<ApiResponse<void>> resendVerificationEmail();

  Future<ApiResponse<Login>> signInWithGoogle();
}
