import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/models/restaurant_search_params.dart';
import '../../data/repositories/food_and_grocery_repository_impl.dart';
import '../../domain/entities/restaurant.dart';

const kDefaultRestaurantParams = RestaurantSearchParams(
  limit: 20,
  page: 1,
  sortBy: 'rating',
  order: 'asc',
);

class RestaurantsListState {
  final ApiResponse<List<Restaurant>> listResponse;
  final List<Restaurant> restaurants;
  final bool hasMore;
  final int currentPage;
  final bool isLoadingMore;
  final RestaurantSearchParams appliedParams;

  const RestaurantsListState({
    required this.listResponse,
    this.restaurants = const [],
    this.hasMore = false,
    this.currentPage = 1,
    this.isLoadingMore = false,
    this.appliedParams = kDefaultRestaurantParams,
  });

  factory RestaurantsListState.initial() => RestaurantsListState(
    listResponse: ApiResponse.initial(),
  );

  // Derived from appliedParams — no separate field needed
  String? get selectedCategoryId => appliedParams.category;

  bool get isSortActive =>
      appliedParams.sortBy != kDefaultRestaurantParams.sortBy ||
      appliedParams.order != kDefaultRestaurantParams.order;

  int get activeFilterCount {
    int count = 0;
    final p = appliedParams;
    if (p.mode != null) count++;
    if (p.isTopRestaurant == true || p.isNewVendor == true) count++;
    if (p.offersOnly == true) count++;
    if (p.rating != null) count++;
    if (p.vegOnly == true || p.nonVegOnly == true) count++;
    if (p.cuisine != null) count++;
    return count;
  }

  RestaurantsListState copyWith({
    ApiResponse<List<Restaurant>>? listResponse,
    List<Restaurant>? restaurants,
    bool? hasMore,
    int? currentPage,
    bool? isLoadingMore,
    RestaurantSearchParams? appliedParams,
  }) {
    return RestaurantsListState(
      listResponse: listResponse ?? this.listResponse,
      restaurants: restaurants ?? this.restaurants,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      appliedParams: appliedParams ?? this.appliedParams,
    );
  }
}

class RestaurantsListNotifier extends Notifier<RestaurantsListState> {
  RestaurantSearchParams _currentParams = kDefaultRestaurantParams;

  RestaurantSearchParams get currentParams => _currentParams;

  @override
  RestaurantsListState build() {
    Future.microtask(loadRestaurants);
    return RestaurantsListState.initial();
  }

  Future<void> loadRestaurants({RestaurantSearchParams? params}) async {
    if (params != null) {
      _currentParams = params.copyWith(page: 1);
    }

    state = state.copyWith(
      listResponse: ApiResponse.loading(),
      restaurants: const [],
      currentPage: 1,
      hasMore: false,
      isLoadingMore: false,
    );

    final response = await ref
        .read(foodAndGroceryRepositoryProvider)
        .searchRestaurants(_currentParams);

    final loaded = response.data ?? [];
    state = state.copyWith(
      listResponse: response,
      restaurants: loaded,
      hasMore: loaded.length >= (_currentParams.limit ?? 20),
      currentPage: _currentParams.page ?? 1,
      appliedParams: _currentParams,
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true);

    final nextPage = state.currentPage + 1;
    final params = _currentParams.copyWith(page: nextPage);

    final response = await ref
        .read(foodAndGroceryRepositoryProvider)
        .searchRestaurants(params);

    final newItems = response.data ?? [];
    final allItems = [...state.restaurants, ...newItems];

    if (response.isCompleted) {
      _currentParams = params;
      state = state.copyWith(
        listResponse: ApiResponse.completed(allItems),
        restaurants: allItems,
        hasMore: newItems.length >= (_currentParams.limit ?? 20),
        currentPage: nextPage,
        isLoadingMore: false,
      );
    } else {
      state = state.copyWith(listResponse: response, isLoadingMore: false);
    }
  }

  Future<void> refresh() => loadRestaurants();

  void updateFilters(RestaurantSearchParams params) => loadRestaurants(params: params);

  Future<void> updateSort(String sortBy, String order) =>
      loadRestaurants(params: _currentParams.copyWith(sortBy: sortBy, order: order));

  Future<void> filterByCategory(String categoryId) async {
    final isSame = _currentParams.category == categoryId;
    await loadRestaurants(params: isSame ? _withoutCategory() : _currentParams.copyWith(category: categoryId));
  }

  // copyWith can't null a field — rebuild without category
  RestaurantSearchParams _withoutCategory() => RestaurantSearchParams(
    cuisine: _currentParams.cuisine,
    rating: _currentParams.rating,
    deliveryTime: _currentParams.deliveryTime,
    minCost: _currentParams.minCost,
    maxCost: _currentParams.maxCost,
    offersOnly: _currentParams.offersOnly,
    isTopRestaurant: _currentParams.isTopRestaurant,
    isNewVendor: _currentParams.isNewVendor,
    sortBy: _currentParams.sortBy,
    order: _currentParams.order,
    limit: _currentParams.limit,
    page: 1,
    mode: _currentParams.mode,
    lat: _currentParams.lat,
    lng: _currentParams.lng,
    addressId: _currentParams.addressId,
    vegOnly: _currentParams.vegOnly,
    nonVegOnly: _currentParams.nonVegOnly,
    foodType: _currentParams.foodType,
  );
}

final restaurantsListProvider =
    NotifierProvider<RestaurantsListNotifier, RestaurantsListState>(
      RestaurantsListNotifier.new,
    );
