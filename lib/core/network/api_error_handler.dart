import 'package:dio/dio.dart';
import '../error/exceptions.dart';
import 'api_error.dart';

class ApiErrorHandler {
  static Exception handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(message: 'Connection timeout');

      case DioExceptionType.badResponse:
        return _handleBadResponse(e);

      case DioExceptionType.cancel:
        return ServerException(message: 'Request cancelled');

      case DioExceptionType.connectionError:
        return NetworkException(message: 'No internet connection');

      default:
        return ServerException(message: e.message ?? 'Unknown error');
    }
  }

  static ApiError toApiError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiError.network('Connection timeout');

      case DioExceptionType.badResponse:
        return _handleBadResponseAsApiError(e);

      case DioExceptionType.cancel:
        return ApiError.server('Request cancelled');

      case DioExceptionType.connectionError:
        return ApiError.network('No internet connection');

      default:
        return ApiError.server(e.message ?? 'Unknown error');
    }
  }

  static Exception _handleBadResponse(DioException e) {
    final statusCode = e.response?.statusCode;
    final responseData = e.response?.data;

    String message = 'Server error';
    if (responseData is Map<String, dynamic>) {
      message =
          responseData['message'] as String? ??
          responseData['error'] as String? ??
          message;
    } else if (responseData is String) {
      message = responseData;
    }

    switch (statusCode) {
      case 400:
        return ValidationException(message: message);
      case 401:
        return UnauthorizedException(message: message);
      case 404:
        return NotFoundException(message: message);
      case 422:
        return ValidationException(message: message);
      case 500:
      case 502:
      case 503:
        return ServerException(message: message, statusCode: statusCode);
      default:
        return ServerException(message: message, statusCode: statusCode);
    }
  }

  static ApiError _handleBadResponseAsApiError(DioException e) {
    final statusCode = e.response?.statusCode;
    final responseData = e.response?.data;

    String message = 'Server error';
    if (responseData is Map<String, dynamic>) {
      message =
          responseData['message'] as String? ??
          responseData['error'] as String? ??
          message;
    } else if (responseData is String) {
      message = responseData;
    }

    switch (statusCode) {
      case 400:
      case 422:
        return ApiError.validation(message);
      case 401:
        return ApiError.unauthorized(message);
      case 404:
        return ApiError.server('Not found', statusCode: 404);
      case 500:
      case 502:
      case 503:
        return ApiError.server(message, statusCode: statusCode);
      default:
        return ApiError.server(message, statusCode: statusCode);
    }
  }
}
