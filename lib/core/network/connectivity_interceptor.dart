import 'package:dio/dio.dart';

class ConnectivityInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout) {
      handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          error: 'No internet connection',
          type: DioExceptionType.connectionError,
        ),
      );
    } else {
      handler.next(err);
    }
  }
}
