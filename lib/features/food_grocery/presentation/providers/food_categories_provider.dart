import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/repositories/food_and_grocery_repository_impl.dart';
import '../../domain/entities/food_category.dart';

// Hard-coded for now; will be made dynamic later
const _kFoodServiceId = '6888a33565bf5efd48c6ad57';

class FoodCategoriesState {
  final ApiResponse<List<FoodCategory>> response;

  const FoodCategoriesState({required this.response});

  factory FoodCategoriesState.initial() =>
      FoodCategoriesState(response: ApiResponse.initial());

  FoodCategoriesState copyWith({ApiResponse<List<FoodCategory>>? response}) {
    return FoodCategoriesState(response: response ?? this.response);
  }
}

class FoodCategoriesNotifier extends Notifier<FoodCategoriesState> {
  @override
  FoodCategoriesState build() {
    Future.microtask(load);
    return FoodCategoriesState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(response: ApiResponse.loading());

    final response = await ref
        .read(foodAndGroceryRepositoryProvider)
        .getFoodCategories(_kFoodServiceId);

    state = state.copyWith(response: response);
  }

  Future<void> refresh() => load();
}

final foodCategoriesProvider =
    NotifierProvider<FoodCategoriesNotifier, FoodCategoriesState>(
      FoodCategoriesNotifier.new,
    );
