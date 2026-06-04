import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:labbaik/features/auth/domain/entities/entities.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_ds.dart';
import '../models/model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._tokenStorage);

  @override
  Future<ApiResponse<Login>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        email: email,
        password: password,
      );

      final login = response.responses?.toEntity();

      await _tokenStorage.saveAccessToken(login!.token);
      await _tokenStorage.saveUserId(login.userId);
      await _tokenStorage.saveUserEmail(email);
      return ApiResponse.completed(login);
    } on ServerException catch (e) {
      return ApiResponse.error(
        ApiError.server(e.message, statusCode: e.statusCode),
      );
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<Register>> register({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.register(
        email: email,
        password: password,
      );

      final r = response.responses!.toEntity();

      await _tokenStorage.saveUserId(r.id);
      await _tokenStorage.saveUserEmail(email);

      return ApiResponse.completed(r);
    } on ServerException catch (e) {
      return ApiResponse.error(
        ApiError.server(e.message, statusCode: e.statusCode),
      );
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } on ValidationException catch (e) {
      return ApiResponse.error(ApiError.validation(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> logout() async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      if (accessToken != null) {
        await _remoteDataSource.logout(accessToken);
      }
      await _tokenStorage.deleteTokens();
      return ApiResponse.completed(null);
    } catch (e) {
      await _tokenStorage.deleteTokens();
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<User>> getCurrentUser() async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      final userId = await _tokenStorage.getUserId();
      final email = await _tokenStorage.getUserEmail();

      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }
      if (userId == null) {
        return ApiResponse.error(ApiError.unauthorized('No user ID'));
      }
      if (email == null) {
        return ApiResponse.error(ApiError.unauthorized('No user email'));
      }

      final userModel = await _remoteDataSource.getCurrentUser(
        accessToken: accessToken,
        userId: userId,
        email: email,
      );
      return ApiResponse.completed(userModel.responses!.toEntity());
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<String>> forgotPassword(String email) async {
    try {
      final userId = await _remoteDataSource.forgotPassword(email);
      await _tokenStorage.saveUserId(userId);
      return ApiResponse.completed(userId);
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> resetPassword({
    required String userId,
    required String newPassword,
  }) async {
    try {
      await _remoteDataSource.resetPassword(
        userId: userId,
        newPassword: newPassword,
      );
      return ApiResponse.completed(null);
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<User>> updateProfile(UpdateProfilePayload payload) async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }

      final requestModel = UpdateProfileRequestModel(
        userId: payload.userId,
        firstName: payload.firstName,
        lastName: payload.lastName,
        dob: payload.dob,
        gender: payload.gender,
        phone: payload.phone,
        isReceiveOffers: payload.isReceiveOffers,
        email: payload.email,
      );

      final userModel = await _remoteDataSource.updateProfile(
        accessToken: accessToken,
        payload: requestModel,
      );

      return ApiResponse.completed(userModel.responses!.toEntity());
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }

      await _remoteDataSource.changePassword(
        accessToken: accessToken,
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      return ApiResponse.completed(null);
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<bool>> verifyEmail(String token) async {
    try {
      final userId = await _tokenStorage.getUserId();
      if (userId != null) {
        final result = await _remoteDataSource.verifyEmail(token, userId);
        return ApiResponse.completed(result);
      }
      return ApiResponse.error(ApiError.validation("No User id"));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> resendVerificationEmail() async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }

      await _remoteDataSource.resendVerificationEmail(accessToken);
      return ApiResponse.completed(null);
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<Login>> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return ApiResponse.error(
          ApiError.validation('Google sign-in cancelled'),
        );
      }

      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;

      if (idToken == null || accessToken == null) {
        return ApiResponse.error(
          ApiError.validation('Failed to get Google tokens'),
        );
      }

      final response = await _remoteDataSource.signInWithGoogle(
        idToken: idToken,
        accessToken: accessToken,
      );

      final login = response.responses?.toEntity();

      await _tokenStorage.saveAccessToken(login!.token);
      await _tokenStorage.saveUserId(login.userId);
      await _tokenStorage.saveUserEmail(googleUser.email);
      return ApiResponse.completed(login);
    } on ServerException catch (e) {
      return ApiResponse.error(
        ApiError.server(e.message, statusCode: e.statusCode),
      );
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  return AuthRepositoryImpl(remoteDataSource, tokenStorage);
});
