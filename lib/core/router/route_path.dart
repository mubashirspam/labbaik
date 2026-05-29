import 'package:labbaik/core/router/app_router.dart';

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
  static String enterDetails(String email) => '/enter-details?email=$email';
  static const String selectCountry = '/select-country';
  static const String welcome = '/welcome';

  // ── Main app ───────────────────────────────
  static String dashboard(int tabIndex) => '/dashboard?t=$tabIndex';
  static String foodAndGrocery(int tabIndex) =>
      '/dashboard/foodandgrocery?t=$tabIndex';

  static const String profile = '/dashboard/profile';
  static const String categories = '/dashboard/categories';
  // static const String search = '/dashboard/search';
  static const String location = '/dashboard/location';
  static const String sideMenu = '/dashboard/menu';

  // ── Restaurant ─────────────────────────────
  static String restaurant(String id) =>
      '/dashboard/foodandgrocery/restaurant?id=$id';
  static String menu(String menuId) =>
      '/dashboard/foodandgrocery/restaurant/menu?menuId=$menuId';
  // static String restaurantSearch() =>
  //     '/dashboard/foodandgrocery/restaurant/search';

  static const String restaurantDetails =
      '/dashboard/foodandgrocery/restaurant/details';
  static const String restaurantReview =
      '/dashboard/foodandgrocery/restaurant/review';
  static const String restaurantInfo =
      '/dashboard/foodandgrocery/restaurant/info';
  static const String customized =
      '/dashboard/foodandgrocery/restaurant/customized';
  static const String addDish = '/dashboard/foodandgrocery/restaurant/add-dish';

  static String _appendToCurrentPath(String newPath) {
    final newPathUri = Uri.parse(newPath);
    final currentUri = appRouter.routeInformationProvider.value.uri;
    Map<String, dynamic> params = Map.of(currentUri.queryParameters);
    params.addAll(newPathUri.queryParameters);
    Uri? loc = Uri(
      path: '${currentUri.path}/${newPathUri.path}'.replaceAll('//', '/'),
      queryParameters: params,
    );

    return loc.toString();
  }
}
