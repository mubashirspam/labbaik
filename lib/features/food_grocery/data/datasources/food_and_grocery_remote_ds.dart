import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_error_handler.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/food_category_model.dart';
import '../models/restaurant_model.dart';
import '../models/restaurant_search_params.dart';

abstract class FoodAndGroceryRemoteDataSource {
  Future<RestaurantModel> searchRestaurants(RestaurantSearchParams params);
  Future<FoodCategoryModel> getFoodCategories(String serviceId);
}

class FoodAndGroceryRemoteDataSourceImpl
    implements FoodAndGroceryRemoteDataSource {
  final DioClient _dioClient;

  FoodAndGroceryRemoteDataSourceImpl(this._dioClient);

  @override
  Future<RestaurantModel> searchRestaurants(
    RestaurantSearchParams params,
  ) async {
    try {
      final response = await _dioClient.get(
        ApiEndpoints.searchRestaurants,
        queryParameters: params.toQueryParameters(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RestaurantModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to fetch restaurants',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }

  @override
  Future<FoodCategoryModel> getFoodCategories(String serviceId) async {
    try {
      final response = await _dioClient.get(
        ApiEndpoints.allCategories(serviceId),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return FoodCategoryModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to fetch categories',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }
}

final foodAndGroceryRemoteDataSourceProvider =
    Provider<FoodAndGroceryRemoteDataSource>((ref) {
      final dioClient = ref.watch(dioClientProvider);
      return FoodAndGroceryRemoteDataSourceImpl(dioClient);
    });
