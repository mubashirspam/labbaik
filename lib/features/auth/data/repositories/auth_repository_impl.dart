import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_ds.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._tokenStorage);

  @override
  Future<ApiResponse<User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        email: email,
        password: password,
      );

      await _tokenStorage.saveAccessToken(response.tokens.accessToken);
      await _tokenStorage.saveRefreshToken(response.tokens.refreshToken);

      return ApiResponse.completed(response.user.toEntity());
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
  Future<ApiResponse<User>> register({
    required String email,
    required String password,
    String? name,
    String? phone,
  }) async {
    try {
      final response = await _remoteDataSource.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
      );

      await _tokenStorage.saveAccessToken(response.tokens.accessToken);
      await _tokenStorage.saveRefreshToken(response.tokens.refreshToken);

      return ApiResponse.completed(response.user.toEntity());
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
      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }

      final userModel = await _remoteDataSource.getCurrentUser(accessToken);
      return ApiResponse.completed(userModel.toEntity());
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<AuthTokens>> refreshToken(String refreshToken) async {
    try {
      final tokens = await _remoteDataSource.refreshToken(refreshToken);
      await _tokenStorage.saveAccessToken(tokens.accessToken);
      await _tokenStorage.saveRefreshToken(tokens.refreshToken);
      return ApiResponse.completed(tokens);
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> forgotPassword(String email) async {
    try {
      await _remoteDataSource.forgotPassword(email);
      return ApiResponse.completed(null);
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }

  @override
  Future<ApiResponse<void>> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      await _remoteDataSource.resetPassword(
        token: token,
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
  Future<ApiResponse<User>> updateProfile({
    String? name,
    String? phone,
    String? avatar,
  }) async {
    try {
      final accessToken = await _tokenStorage.getAccessToken();
      if (accessToken == null) {
        return ApiResponse.error(ApiError.unauthorized('No access token'));
      }

      final userModel = await _remoteDataSource.updateProfile(
        accessToken: accessToken,
        name: name,
        phone: phone,
        avatar: avatar,
      );

      return ApiResponse.completed(userModel.toEntity());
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
      final result = await _remoteDataSource.verifyEmail(token);
      return ApiResponse.completed(result);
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
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  return AuthRepositoryImpl(remoteDataSource, tokenStorage);
});
