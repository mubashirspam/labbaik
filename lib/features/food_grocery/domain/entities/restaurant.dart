class Restaurant {
  final String id;
  final String vendorName;
  final String? companyName;
  final String? brandName;
  final List<String> cuisines;
  final List<Rating> rating;
  final int reviewCount;
  final String? deliveryTime;
  final int deliveryCharge;
  final List<Offer> offers;
  final List<String> restaurantImage;
  final bool isTopRestaurant;
  final List<String> foodImages;
  final String brandLogo;
  final String? isActiveStatus;
  final String? status;
  final double minimumOrderValue;
  final List<String> paymentMethods;
  final String? profileImages;

  Restaurant({
    required this.id,
    required this.vendorName,
    this.companyName,
    this.brandLogo = '',
    this.brandName,
    this.cuisines = const [],
    this.rating = const [],
    this.reviewCount = 0,
    this.deliveryTime,
    this.deliveryCharge = 0,
    this.offers = const [],
    this.restaurantImage = const [],
    this.isTopRestaurant = false,
    this.foodImages = const [],
    this.isActiveStatus,
    this.status,
    this.minimumOrderValue = 0.0,
    this.paymentMethods = const [],
    this.profileImages,
  });
}

class Offer {
  final String? title;
  final int? discountPercent;
  final double? deliveryofferValue;
  final bool? freedelivery;
  final String? status;
  final String? approvedBy;
  final DateTime? approvedAt;

  Offer({
    this.title,
    this.discountPercent,
    this.deliveryofferValue,
    this.freedelivery,
    this.status,
    this.approvedBy,
    this.approvedAt,
  });
}

class Rating {
  final double? rating;
  final String? comment;
  final String? userId;

  Rating({this.rating, this.comment, this.userId});
}
