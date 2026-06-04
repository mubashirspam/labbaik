

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginModel> login({required String email, required String password});

  Future<RegisterModel> register({
    required String email,
    required String password,
  });

  Future<void> logout(String accessToken);

  Future<UserModel> getCurrentUser({
    required String accessToken,
    required String userId,
    required String email,
  });

  Future<String> forgotPassword(String email);

  Future<void> resetPassword({
    required String userId,
    required String newPassword,
  });

  Future<UserModel> updateProfile({
    required String accessToken,
    required UpdateProfileRequestModel payload,
  });

  Future<void> changePassword({
    required String accessToken,
    required String oldPassword,
    required String newPassword,
  });

  Future<bool> verifyEmail(String token, String userId);

  Future<void> resendVerificationEmail(String accessToken);

  Future<LoginModel> signInWithGoogle({
    required String idToken,
    required String accessToken,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  @override
  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<RegisterModel> register({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.register,
        data: {'email': email, 'password': password, 'user_type': 'user'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegisterModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Registration failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<void> logout(String accessToken) async {
    try {
      await _dioClient.post(
        ApiEndpoints.logout,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<UserModel> getCurrentUser({
    required String accessToken,
    required String userId,
    required String email,
  }) async {
    try {
      final response = await _dioClient.get(
        ApiEndpoints.getUserById(userId),
        data: {'user_email': email},
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to get user',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<String> forgotPassword(String email) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.forgotPassword,
        data: {'user_email': email},
      );
     
      final userId = response.data['responses']['_id'] as String;
      return userId;
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<void> resetPassword({
    required String userId,
    required String newPassword,
  }) async {
    try {
      await _dioClient.post(
        ApiEndpoints.resetPassword(userId),
        data: {"password": newPassword, "user_type": "user"},
      );
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<UserModel> updateProfile({
    required String accessToken,
    required UpdateProfileRequestModel payload,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.updateUserProfile,
        data: payload.toJson(),
        // options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Profile update failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<void> changePassword({
    required String accessToken,
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _dioClient.post(
        ApiEndpoints.changePassword,
        data: {'old_password': oldPassword, 'new_password': newPassword},
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<bool> verifyEmail(String otp, userId) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.verifyOtp,
        data: {"otp": otp, "user_id": userId},
      );
     

      return response.statusCode == 200;
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<void> resendVerificationEmail(String accessToken) async {
    try {
      await _dioClient.post(
        ApiEndpoints.resendVerification,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<LoginModel> signInWithGoogle({
    required String idToken,
    required String accessToken,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.googleLogin,
        data: {'idToken': idToken, 'accessToken': accessToken},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Google sign-in failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }
}

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRemoteDataSourceImpl(dioClient);
});
