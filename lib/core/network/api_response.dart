import 'dart:async';
import 'dart:developer';
import 'status.dart';
import 'api_error.dart';

class ApiResponse<T> {
  Status status;
  T? data;
  ApiError? error;
  Completer<T>? _completer;

  ApiResponse.initial() : status = Status.initial {
    _completer = Completer<T>();
  }

  ApiResponse.loading() : status = Status.loading {
    _completer = Completer<T>();
  }

  ApiResponse.completed(this.data) : status = Status.completed {
    _completer = Completer<T>();
    if (data != null) {
      _completer!.complete(data);
    }
  }

  ApiResponse.error(this.error) : status = Status.error {
    _completer = Completer<T>();
    if (error != null) {
      log('API Error: ${error!.message}', name: 'ApiResponse');
    }
  }

  Future<T> get future => _completer!.future;

  bool get isInitial => status == Status.initial;
  bool get isLoading => status == Status.loading;
  bool get isCompleted => status == Status.completed;
  bool get isError => status == Status.error;

  void complete(T result) {
    if (!_completer!.isCompleted) {
      data = result;
      status = Status.completed;
      _completer!.complete(result);
    }
  }

  void completeWithError(ApiError err) {
    if (!_completer!.isCompleted) {
      error = err;
      status = Status.error;
      log('API Error: ${err.message}', name: 'ApiResponse');
    }
  }

  @override
  String toString() {
    return "Status : $status \n Message : ${error?.message} \n Data : $data";
  }
}

extension ApiResponseExtension<T> on ApiResponse<T> {
  void when({
    void Function()? onInitial,
    void Function()? onLoading,
    void Function(T data)? onCompleted,
    void Function(ApiError error)? onError,
  }) {
    switch (status) {
      case Status.initial:
        onInitial?.call();
        break;
      case Status.loading:
        onLoading?.call();
        break;
      case Status.completed:
        if (data != null) onCompleted?.call(data as T);
        break;
      case Status.error:
        if (error != null) onError?.call(error!);
        break;
    }
  }

  R map<R>({
    required R Function() onInitial,
    required R Function() onLoading,
    required R Function(T data) onCompleted,
    required R Function(ApiError error) onError,
  }) {
    switch (status) {
      case Status.initial:
        return onInitial();
      case Status.loading:
        return onLoading();
      case Status.completed:
        return onCompleted(data as T);
      case Status.error:
        return onError(error!);
    }
  }
}
