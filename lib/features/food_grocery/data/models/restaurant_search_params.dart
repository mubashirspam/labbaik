class RestaurantSearchParams {
  final String? category;
  final String? cuisine;
  final double? rating;
  final int? deliveryTime;
  final double? minCost;
  final double? maxCost;
  final bool? offersOnly;
  final bool? isTopRestaurant;
  final bool? isNewVendor;
  final bool? isMostFavorite;
  final bool? isOnTimePreparation;
  final bool? isFrequentlyReordered;
  final String? restaurant;
  final String? sortBy;
  final String? order;
  final int? limit;
  final int? page;
  final String? mode;
  final double? lat;
  final double? lng;
  final String? addressId;
  final bool? vegOnly;
  final bool? nonVegOnly;
  final String? foodType;

  const RestaurantSearchParams({
    this.category,
    this.cuisine,
    this.rating,
    this.deliveryTime,
    this.minCost,
    this.maxCost,
    this.offersOnly,
    this.isTopRestaurant,
    this.isNewVendor,
    this.isMostFavorite,
    this.isOnTimePreparation,
    this.isFrequentlyReordered,
    this.restaurant,
    this.sortBy,
    this.order,
    this.limit,
    this.page,
    this.mode,
    this.lat,
    this.lng,
    this.addressId,
    this.vegOnly,
    this.nonVegOnly,
    this.foodType,
  });

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {};

    if (category != null) params['category'] = category;
    if (cuisine != null) params['cuisine'] = cuisine;
    if (rating != null) params['rating'] = rating;
    if (deliveryTime != null) params['deliveryTime'] = deliveryTime;
    if (minCost != null) params['minCost'] = minCost;
    if (maxCost != null) params['maxCost'] = maxCost;
    if (offersOnly != null) params['offersOnly'] = offersOnly;
    if (isTopRestaurant != null) params['isTopRestaurant'] = isTopRestaurant;
    if (isNewVendor != null) params['isNewVendor'] = isNewVendor;
    if (isMostFavorite != null) params['isMostFavorite'] = isMostFavorite;
    if (isOnTimePreparation != null) params['isOnTimePreparation'] = isOnTimePreparation;
    if (isFrequentlyReordered != null) params['isFrequentlyReordered'] = isFrequentlyReordered;
    if (restaurant != null) params['restaurant'] = restaurant;
    if (sortBy != null) params['sortBy'] = sortBy;
    if (order != null) params['order'] = order;
    if (limit != null) params['limit'] = limit;
    if (page != null) params['page'] = page;
    if (mode != null) params['mode'] = mode;
    if (lat != null) params['lat'] = lat;
    if (lng != null) params['lng'] = lng;
    if (addressId != null) params['addressId'] = addressId;
    if (vegOnly != null) params['vegOnly'] = vegOnly;
    if (nonVegOnly != null) params['nonVegOnly'] = nonVegOnly;
    if (foodType != null) params['foodType'] = foodType;

    return params;
  }

  RestaurantSearchParams copyWith({
    String? category,
    String? cuisine,
    double? rating,
    int? deliveryTime,
    double? minCost,
    double? maxCost,
    bool? offersOnly,
    bool? isTopRestaurant,
    bool? isNewVendor,
    bool? isMostFavorite,
    bool? isOnTimePreparation,
    bool? isFrequentlyReordered,
    String? restaurant,
    String? sortBy,
    String? order,
    int? limit,
    int? page,
    String? mode,
    double? lat,
    double? lng,
    String? addressId,
    bool? vegOnly,
    bool? nonVegOnly,
    String? foodType,
  }) {
    return RestaurantSearchParams(
      category: category ?? this.category,
      cuisine: cuisine ?? this.cuisine,
      rating: rating ?? this.rating,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      minCost: minCost ?? this.minCost,
      maxCost: maxCost ?? this.maxCost,
      offersOnly: offersOnly ?? this.offersOnly,
      isTopRestaurant: isTopRestaurant ?? this.isTopRestaurant,
      isNewVendor: isNewVendor ?? this.isNewVendor,
      isMostFavorite: isMostFavorite ?? this.isMostFavorite,
      isOnTimePreparation: isOnTimePreparation ?? this.isOnTimePreparation,
      isFrequentlyReordered: isFrequentlyReordered ?? this.isFrequentlyReordered,
      restaurant: restaurant ?? this.restaurant,
      sortBy: sortBy ?? this.sortBy,
      order: order ?? this.order,
      limit: limit ?? this.limit,
      page: page ?? this.page,
      mode: mode ?? this.mode,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      addressId: addressId ?? this.addressId,
      vegOnly: vegOnly ?? this.vegOnly,
      nonVegOnly: nonVegOnly ?? this.nonVegOnly,
      foodType: foodType ?? this.foodType,
    );
  }
}
