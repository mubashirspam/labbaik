import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/models.dart';

abstract class HomeRemoteDataSource {
  Future<ServiceModel> getAllServices();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioClient _dioClient;

  HomeRemoteDataSourceImpl(this._dioClient);

  @override
  Future<ServiceModel> getAllServices() async {
    try {
      final response = await _dioClient.get(ApiEndpoints.allServices);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ServiceModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to fetch services',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }
}

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return HomeRemoteDataSourceImpl(dioClient);
});
