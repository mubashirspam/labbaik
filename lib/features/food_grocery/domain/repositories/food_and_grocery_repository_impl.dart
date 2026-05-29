import 'package:labbaik/core/core.dart';
import 'package:labbaik/features/food_grocery/domain/entities/food_category.dart';
import 'package:labbaik/features/food_grocery/domain/entities/restaurant.dart';
import '../../data/models/restaurant_search_params.dart';

abstract class FoodAndGroceryRepository {
  Future<ApiResponse<List<Restaurant>>> searchRestaurants(
    RestaurantSearchParams params,
  );
  Future<ApiResponse<List<FoodCategory>>> getFoodCategories(String serviceId);
}
