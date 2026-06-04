abstract class ApiEndpoints {
  // Authentication endpoints
  static String get signUp => '/api/user/signup';
  static String get register => '/api/user/signup'; // Alias for signUp
  static String get login => '/api/user/login';
  static String get logout => '/auth/logout';
  static String get currentUser => '/auth/me';
  static String getUserById(String userId) => '/api/user/getUserById/$userId';
  static String get refreshToken => '/auth/refresh';
  static String get forgotPassword => '/api/user/forgotPassword';
  static String resetPassword(String userId) =>
      '/api/user/new-password/$userId';
  static String get updateUserProfile => '/api/user/updateUserProfile';
  static String get updateProfile =>
      '/api/user/updateUserProfile'; // Alias for updateUserProfile
  static String get changePassword => '/auth/change-password';
  static String get verifyEmail => '/auth/verify-email';
  static String get resendVerification => '/auth/resend-verification';
  static String get verifyOtp => '/api/otpRouter/verifyOtp';
  static String get googleLogin => '/api/user/googleLogin';

  /// POST Google token to backend; body: { "token": idToken }; response: { "token": "jwt..." } or { "token", "user_id" }
  static String get authGoogle => '/auth/google';

  /// Services
  static String get allServices => '/api/v1/service/getallservice';

  /// Get all category masters (What your mind)
  static String allCategories(String serviceId) =>
      '/api/admin/category-masters?serviceId=$serviceId';

  /// Vendors (restaurants) list – search-restaurant
  static String get searchRestaurants => '/api/menu/search-restaurant';

  /// Restaurant details by vendor id – get-restaurant-byId
  static String getRestaurantById(String vendorId) =>
      '/api/menu/get-restaurant-byId/$vendorId';

  /// Menu items for a vendor – get-menu
  static String getMenu(String vendorId) => '/api/menu/get-menu/$vendorId';

  /// User favourites
  static String get addFavourite => '/api/user/addFavourite';
  static String get removeFavourite => '/api/user/removeFavourite';
  static String getUserFavourite(String userId) =>
      '/api/user/getUserFavourite/$userId';

  /// POST submit review: body { serviceid, restaurant_id, rating, review }
  static String get userReview => '/api/user/userReview';

  /// GET reviews for restaurant
  static String getReview(String restaurantId) =>
      '/api/user/getReview/$restaurantId';
}
