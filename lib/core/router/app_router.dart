import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/features/auth/presentation/screens/login_home_screen.dart';
import 'package:labbaik/features/auth/presentation/screens/profile_screen.dart';
import 'package:labbaik/features/food_grocery/presentation/screens/food_main_screen.dart';
import 'package:labbaik/features/food_grocery/presentation/screens/restaurant_search_screen.dart';

import 'package:labbaik/features/main/presentation/screens/main_screen.dart';

import '../../features/auth/presentation/screens/screens.dart';
import '../../features/home/presentation/screens/screens.dart';
import '../../features/food_grocery/presentation/screens/screens.dart';
import 'redirect.dart';
export 'route_path.dart';

final appRouter = GoRouter(
  initialLocation: RoutePath.splash,
  debugLogDiagnostics: true,
  redirectLimit: 5,
  redirect: handleRedirect,
  errorBuilder: (context, state) => _ErrorScreen(error: state.error),
  routes: [
    GoRoute(
      path: RoutePath.splash,
      name: 'splash',
      pageBuilder: (_, _) => _noTransitionPage(const SplashScreen()),
    ),

    GoRoute(
      path: RoutePath.onboarding,
      name: 'onboarding',
      pageBuilder: (_, _) => _slidePage(const OnboardingScreen()),
    ),

    GoRoute(
      path: RoutePath.locationPermission,
      name: 'locationPermission',
      pageBuilder: (_, _) => _slidePage(const LocationPermissionScreen()),
    ),

    GoRoute(
      path: RoutePath.loginHome,
      name: 'loginHome',
      pageBuilder: (_, _) => _slidePage(const LoginHomeScreen()),
    ),

    GoRoute(
      path: RoutePath.login,
      name: 'login',
      pageBuilder: (_, _) => _slidePage(const LoginScreen()),
    ),

    GoRoute(
      path: RoutePath.register,
      name: 'register',
      pageBuilder: (_, _) => _slidePage(const RegisterScreen()),
    ),

    GoRoute(
      path: RoutePath.forgotPassword,
      name: 'forgotPassword',
      pageBuilder: (_, _) => _slidePage(const ForgotPasswordScreen()),
    ),

    GoRoute(
      path: RoutePath.otp,
      name: 'otp',
      pageBuilder: (_, state) {
        final email = state.uri.queryParameters['email'] ?? '';
        final flow = state.uri.queryParameters['flow'] ?? 'verify';
        final userId = state.uri.queryParameters['userId'] ?? '';
        return _slidePage(OtpScreen(email: email, flow: flow, userId: userId));
      },
    ),

    GoRoute(
      path: RoutePath.newPassword,
      name: 'newPassword',
      pageBuilder: (_, state) {
        final userId = state.uri.queryParameters['userId'] ?? '';
        return _slidePage(NewPasswordScreen(userId: userId));
      },
    ),

    GoRoute(
      path: RoutePath.passwordSuccess,
      name: 'passwordSuccess',
      pageBuilder: (_, _) => _fadePage(const PasswordSuccessScreen()),
    ),

    GoRoute(
      path: RoutePath.welcome,
      name: 'welcome',
      pageBuilder: (_, _) => _fadePage(const WelcomeScreen()),
    ),

    GoRoute(
      path: '/enter-details',
      name: 'enterDetails',
      pageBuilder: (_, state) {
        final email = state.uri.queryParameters['email'] ?? '';
        return _slidePage(EnterDetailsScreen(email: email));
      },
    ),

    GoRoute(
      path: '/select-country',
      name: 'selectCountry',
      pageBuilder: (_, _) => _slidePage(const SelectCountryScreen()),
    ),

    GoRoute(
      path: '/dashboard',
      pageBuilder: (context, state) {
        final int tabIndex =
            int.tryParse(state.uri.queryParameters['t'] ?? '') ?? 0;

        return _noTransitionPage(MainScreen(tabIndex: tabIndex));
      },
      routes: [
        GoRoute(
          path: 'foodandgrocery',
          builder: (context, state) {
            final int tabIndex =
                int.tryParse(state.uri.queryParameters['t'] ?? '') ?? 1;

            return FoodMainScreen(tabIndex: tabIndex);
          },
          routes: [
            GoRoute(
              path: 'restaurant',
              pageBuilder: (_, state) {
                final id = state.uri.queryParameters['id'] ?? '';
                return _slidePage(RestaurantScreen(restaurantId: id));
              },

              routes: [
                GoRoute(
                  path: 'menu',
                  pageBuilder: (_, state) {
                    final menuId = state.uri.queryParameters['menuId'] ?? '';
                    return _slidePage(MenuDetailsScreen(menuId: menuId));
                  },
                ),
                // GoRoute(
                //   path: 'search',
                //   pageBuilder: (_, state) {
                //     return _slidePage(const RestaurantSearchScreen());
                //   },
                // ),
                GoRoute(
                  path: 'info',
                  name: 'restaurantInfo',
                  pageBuilder: (_, _) =>
                      _slidePage(const RestaurantInfoScreen()),
                ),
                GoRoute(
                  path: 'review',
                  name: 'restaurantReview',
                  pageBuilder: (_, _) =>
                      _slidePage(const RestaurantReviewScreen()),
                ),
              ],
            ),

            GoRoute(
              path: RoutePath.restaurantDetails,
              name: 'restaurantDetails',
              pageBuilder: (_, _) =>
                  _slidePage(const RestaurantDetailsScreen()),
            ),
          ],
        ),
        GoRoute(
          path: 'profile',
          pageBuilder: (_, _) => _slidePage(const ProfileScreen()),
        ),

        GoRoute(
          path: 'categories',

          pageBuilder: (_, _) => _slidePage(const AllCategoriesScreen()),
        ),
      ],
    ),
  ],
);

CustomTransitionPage<void> _noTransitionPage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionsBuilder: (_, _, _, child) => child,
  );
}

CustomTransitionPage<void> _slidePage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
        child: child,
      );
    },
  );
}

CustomTransitionPage<void> _fadePage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
        child: child,
      );
    },
  );
}

class _ErrorScreen extends StatelessWidget {
  final Exception? error;
  const _ErrorScreen({this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            const Text('Page not found'),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go(RoutePath.splash),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
