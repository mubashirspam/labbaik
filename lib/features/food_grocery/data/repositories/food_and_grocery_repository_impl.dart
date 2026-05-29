import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/features/food_grocery/data/datasources/food_and_grocery_remote_ds.dart';
import 'package:labbaik/features/food_grocery/domain/entities/food_category.dart';
import 'package:labbaik/features/food_grocery/domain/entities/restaurant.dart';
import 'package:labbaik/features/food_grocery/domain/repositories/food_and_grocery_repository_impl.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_error.dart';
import '../models/restaurant_search_params.dart';

class FoodAndGroceryRepositoryImpl implements FoodAndGroceryRepository {
  final FoodAndGroceryRemoteDataSource _remoteDataSource;

  FoodAndGroceryRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResponse<List<Restaurant>>> searchRestaurants(
    RestaurantSearchParams params,
  ) async {
    try {
      final response = await _remoteDataSource.searchRestaurants(params);

      if (response.data == null || response.data!.isEmpty) {
        return ApiResponse.completed([]);
      }

      final restaurants = response.data!
          .map((model) {
            try {
              return model.toEntity();
            } catch (e) {
              return null;
            }
          })
          .whereType<Restaurant>()
          .toList();

      return ApiResponse.completed(restaurants);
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
  Future<ApiResponse<List<FoodCategory>>> getFoodCategories(
    String serviceId,
  ) async {
    try {
      final response = await _remoteDataSource.getFoodCategories(serviceId);

      if (response.data == null || response.data!.isEmpty) {
        return ApiResponse.completed([]);
      }

      final categories = response.data!
          .map((datum) => datum.toEntity())
          .whereType<FoodCategory>()
          .toList();

      return ApiResponse.completed(categories);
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
}

final foodAndGroceryRepositoryProvider = Provider<FoodAndGroceryRepository>((
  ref,
) {
  final remoteDataSource = ref.watch(foodAndGroceryRemoteDataSourceProvider);
  return FoodAndGroceryRepositoryImpl(remoteDataSource);
});
