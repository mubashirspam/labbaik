abstract class RoutePath {
  RoutePath._();

  // ── Auth flow ──────────────────────────────
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String locationPermission = '/location-permission';
  static const String login = '/login';
  static const String loginHome = '/login-home';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String newPassword = '/new-password';
  static const String passwordSuccess = '/password-success';
  static const String enterDetails = '/enter-details';
  static const String welcome = '/welcome';

  // ── Main app ───────────────────────────────
  static const String home = '/home';
  static const String homeFilter = '/home/filter';
  static const String categories = '/home/categories';
  static const String search = '/home/search';
  static const String location = '/location';
  static const String sideMenu = '/menu';

  // ── Restaurant ─────────────────────────────
  static const String restaurant = '/restaurant';
  static const String restaurantDetails = '/restaurant/details';
  static const String restaurantReview = '/restaurant/review';
  static const String restaurantReply = '/restaurant/reply';
  static const String customized = '/restaurant/customized';
  static const String addDish = '/restaurant/add-dish';
}
