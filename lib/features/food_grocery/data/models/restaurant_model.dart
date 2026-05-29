import 'package:labbaik/features/food_grocery/domain/entities/restaurant.dart';

class RestaurantModel {
  final bool? success;
  final List<RestaurantResponseModel>? data;
  final List<RestaurantResponseModel>? temporaryClosed;
  final int? dataCount;
  final int? temporaryClosedCount;

  RestaurantModel({
    this.success,
    this.data,
    this.temporaryClosed,
    this.dataCount,
    this.temporaryClosedCount,
  });

  factory RestaurantModel.fromJson(
    Map<String, dynamic> json,
  ) => RestaurantModel(
    success: json['success'] as bool?,
    data: json['data'] == null
        ? []
        : List<RestaurantResponseModel>.from(
            json['data']!
                .map(
                  (x) => RestaurantResponseModel.fromJson(
                    x as Map<String, dynamic>,
                  ),
                )
                .where((restaurant) => _isValidRestaurant(restaurant))
                .toList(),
          ),
    temporaryClosed: json['temporaryClosed'] == null
        ? []
        : List<RestaurantResponseModel>.from(
            json['temporaryClosed']!
                .map(
                  (x) => RestaurantResponseModel.fromJson(
                    x as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
    dataCount: json['dataCount'] as int?,
    temporaryClosedCount: json['temporaryClosedCount'] as int?,
  );

  static bool _isValidRestaurant(RestaurantResponseModel restaurant) {
    return restaurant.id != null &&
        restaurant.id!.trim().isNotEmpty &&
        restaurant.vendorName != null &&
        restaurant.vendorName!.trim().isNotEmpty;
  }
}

class RestaurantResponseModel {
  final String? id;
  final String? vendorName;
  final String? companyName;
  final String? brandName;
  final List<String>? cuisines;
  final List<RatingModel>? rating;
  final int? reviewCount;
  final String? deliveryTime;
  final int? deliveryCharge;
  final List<OfferModel>? offers;
  final List<String>? restaurantImage;
  final bool? isTopRestaurant;
  final List<String>? foodImages;
  final String? isActiveStatus;
  final String? status;
  final double? minimumOrderValue;
  final List<String>? paymentMethods;
  final String? profileImages;
  final List<BrandLogo>? brandLogo;

  RestaurantResponseModel({
    this.id,
    this.vendorName,
    this.companyName,
    this.brandName,
    this.cuisines,
    this.rating,
    this.reviewCount,
    this.deliveryTime,
    this.deliveryCharge,
    this.offers,
    this.restaurantImage,
    this.isTopRestaurant,
    this.foodImages,
    this.isActiveStatus,
    this.status,
    this.minimumOrderValue,
    this.paymentMethods,
    this.profileImages,
    this.brandLogo,
  });

  factory RestaurantResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => RestaurantResponseModel(
    id: json['_id'] as String?,
    vendorName: json['vendor_name'] as String?,
    companyName: json['company_name'] as String?,
    brandName: json['brand_name'] as String?,
    cuisines: json['cuisines'] == null
        ? []
        : List<String>.from(json['cuisines']!.map((x) => x as String)),
    rating: json['rating'] == null
        ? []
        : List<RatingModel>.from(
            json['rating']!.map(
              (x) => RatingModel.fromJson(x as Map<String, dynamic>),
            ),
          ),
    reviewCount: json['review_count'] as int?,
    deliveryTime: json['delivery_time'] as String?,
    deliveryCharge: json['delivery_charge'] as int?,
    offers: json['offers'] == null
        ? []
        : List<OfferModel>.from(
            json['offers']!.map(
              (x) => OfferModel.fromJson(x as Map<String, dynamic>),
            ),
          ),
    restaurantImage: json['restaurant_image'] == null
        ? []
        : List<String>.from(json['restaurant_image']!.map((x) => x as String)),
    isTopRestaurant: json['isTopRestaurant'] as bool?,
    foodImages: json['food_images'] == null
        ? []
        : List<String>.from(json['food_images']!.map((x) => x as String)),
    isActiveStatus: json['isActiveStatus'] as String?,
    status: json['status'] as String?,
    minimumOrderValue: json['minimum_order_value']?.toDouble(),
    paymentMethods: json['paymentMethods'] == null
        ? []
        : List<String>.from(json['paymentMethods']!.map((x) => x as String)),
    profileImages: json['profile_images'] as String?,
    brandLogo: json["brand_logo"] == null
        ? []
        : List<BrandLogo>.from(
            json["brand_logo"]!.map((x) => BrandLogo.fromJson(x)),
          ),
  );

  Restaurant toEntity() {
    _requireField(id, 'id');
    _requireField(vendorName, 'vendor_name');

    return Restaurant(
      id: id!.trim(),
      brandLogo: (brandLogo?.isNotEmpty == true)
          ? _optional(brandLogo!.first.url) ?? ''
          : '',
      vendorName: vendorName!.trim(),
      companyName: _optional(companyName),
      brandName: _optional(brandName),
      cuisines: cuisines ?? [],
      rating: rating?.map((x) => x.toEntity()).toList() ?? [],
      reviewCount: reviewCount ?? 0,
      deliveryTime: _optional(deliveryTime),
      deliveryCharge: deliveryCharge ?? 0,
      offers: offers?.map((x) => x.toEntity()).toList() ?? [],
      restaurantImage: restaurantImage ?? [],
      isTopRestaurant: isTopRestaurant ?? false,
      foodImages: foodImages ?? [],
      isActiveStatus: _optional(isActiveStatus),
      status: _optional(status),
      minimumOrderValue: minimumOrderValue ?? 0.0,
      paymentMethods: paymentMethods ?? [],
      profileImages: _optional(profileImages),
    );
  }

  static void _requireField(dynamic value, String field) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      throw Exception('Missing required restaurant field: $field');
    }
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}

class OfferModel {
  final String? title;
  final int? discountPercent;
  final double? deliveryofferValue;
  final bool? freedelivery;
  final String? status;
  final String? approvedBy;
  final DateTime? approvedAt;

  OfferModel({
    this.title,
    this.discountPercent,
    this.deliveryofferValue,
    this.freedelivery,
    this.status,
    this.approvedBy,
    this.approvedAt,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) => OfferModel(
    title: json['title'] as String?,
    discountPercent: json['discountPercent'] as int?,
    deliveryofferValue: json['deliveryofferValue']?.toDouble(),
    freedelivery: json['freedelivery'] as bool?,
    status: json['status'] as String?,
    approvedBy: json['approvedBy'] as String?,
    approvedAt: json['approvedAt'] == null
        ? null
        : DateTime.parse(json['approvedAt'] as String),
  );

  Offer toEntity() {
    return Offer(
      title: _optional(title),
      discountPercent: discountPercent,
      deliveryofferValue: deliveryofferValue,
      freedelivery: freedelivery,
      status: _optional(status),
      approvedBy: _optional(approvedBy),
      approvedAt: approvedAt,
    );
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}

class RatingModel {
  final double? rating;
  final String? comment;
  final String? userId;

  RatingModel({this.rating, this.comment, this.userId});

  factory RatingModel.fromJson(Map<String, dynamic> json) => RatingModel(
    rating: json['rating']?.toDouble(),
    comment: json['comment'] as String?,
    userId: json['userId'] as String?,
  );

  Rating toEntity() {
    return Rating(
      rating: rating,
      comment: _optional(comment),
      userId: _optional(userId),
    );
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}

class BrandLogo {
  String? key;
  String? url;
  String? status;
  String? id;

  BrandLogo({this.key, this.url, this.status, this.id});

  factory BrandLogo.fromJson(Map<String, dynamic> json) => BrandLogo(
    key: json["key"],
    url: json["url"],
    status: json["status"],
    id: json["_id"],
  );
}
