class ApiError {
  final String message;
  final int? statusCode;
  final String? code;
  final dynamic data;

  const ApiError({
    required this.message,
    this.statusCode,
    this.code,
    this.data,
  });

  factory ApiError.fromException(Exception exception) {
    if (exception.toString().contains('SocketException')) {
      return const ApiError(
        message: 'No internet connection',
        code: 'NETWORK_ERROR',
      );
    }
    return ApiError(
      message: exception.toString(),
      code: 'UNKNOWN_ERROR',
    );
  }

  factory ApiError.network(String message) {
    return ApiError(
      message: message,
      code: 'NETWORK_ERROR',
    );
  }

  factory ApiError.server(String message, {int? statusCode}) {
    return ApiError(
      message: message,
      statusCode: statusCode,
      code: 'SERVER_ERROR',
    );
  }

  factory ApiError.unauthorized(String message) {
    return ApiError(
      message: message,
      statusCode: 401,
      code: 'UNAUTHORIZED',
    );
  }

  factory ApiError.validation(String message) {
    return ApiError(
      message: message,
      statusCode: 422,
      code: 'VALIDATION_ERROR',
    );
  }

  bool get isNetworkError => code == 'NETWORK_ERROR';
  bool get isServerError => code == 'SERVER_ERROR';
  bool get isUnauthorized => code == 'UNAUTHORIZED';
  bool get isValidationError => code == 'VALIDATION_ERROR';

  @override
  String toString() {
    return 'ApiError(message: $message, code: $code, statusCode: $statusCode)';
  }
}
