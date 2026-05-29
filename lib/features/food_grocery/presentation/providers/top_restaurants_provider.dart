import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/models/restaurant_search_params.dart';
import '../../data/repositories/food_and_grocery_repository_impl.dart';
import '../../domain/entities/restaurant.dart';

class TopRestaurantsState {
  final ApiResponse<List<Restaurant>> response;

  const TopRestaurantsState({required this.response});

  factory TopRestaurantsState.initial() =>
      TopRestaurantsState(response: ApiResponse.initial());

  TopRestaurantsState copyWith({ApiResponse<List<Restaurant>>? response}) {
    return TopRestaurantsState(response: response ?? this.response);
  }
}

class TopRestaurantsNotifier extends Notifier<TopRestaurantsState> {
  @override
  TopRestaurantsState build() {
    Future.microtask(load);
    return TopRestaurantsState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(response: ApiResponse.loading());

    const params = RestaurantSearchParams(
      isTopRestaurant: true,
      limit: 10,
      page: 1,
      sortBy: 'rating',
      order: 'desc',
    );

    final response = await ref
        .read(foodAndGroceryRepositoryProvider)
        .searchRestaurants(params);

    state = state.copyWith(response: response);
  }

  Future<void> refresh() => load();
}

final topRestaurantsProvider =
    NotifierProvider<TopRestaurantsNotifier, TopRestaurantsState>(
      TopRestaurantsNotifier.new,
    );
