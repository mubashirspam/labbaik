import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/features/auth/auth.dart';
import 'package:labbaik/features/auth/presentation/screens/login_home_screen.dart';

import '../../features/auth/presentation/screens/screens.dart';
import '../../features/home/presentation/screens/screens.dart';
import '../../features/restaurant/presentation/screens/screens.dart';

// ─── Screen imports ────────────────────────────────────────────────────────
// Auth, Home, Restaurant

// ─── Public routes (no auth required) ──────────────────────────────────────
const _publicRoutes = {
  RoutePath.splash,
  RoutePath.onboarding,
  RoutePath.locationPermission,
  RoutePath.login,
  RoutePath.loginHome,
  RoutePath.register,
  RoutePath.forgotPassword,
  RoutePath.otp,
  RoutePath.newPassword,
  RoutePath.passwordSuccess,
  RoutePath.welcome,
  RoutePath.enterDetails,
};

// ─── Router provider ────────────────────────────────────────────────────────
final appRouterProvider = Provider<GoRouter>((ref) {
  final authNotifier = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: RoutePath.splash,
    debugLogDiagnostics: false, // set true during dev if needed
    refreshListenable: authNotifier,

    // ── Global redirect logic ──────────────────────────────────────────────
    redirect: (context, state) {
      final isAuthenticated = authNotifier.state.isAuthenticated;
      final path = state.matchedLocation;

      // Still on splash — let SplashScreen handle navigation itself
      if (path == RoutePath.splash) return null;

      // Not authenticated trying to access protected route → send to login
      if (!isAuthenticated && !_publicRoutes.contains(path)) {
        return RoutePath.home;
      }

      // Authenticated but stuck on an auth screen → send home
      if (isAuthenticated && _publicRoutes.contains(path)) {
        return RoutePath.home;
      }

      return null;
    },

    // ── Error page ─────────────────────────────────────────────────────────
    errorBuilder: (context, state) => _ErrorScreen(error: state.error),

    // ── Routes ─────────────────────────────────────────────────────────────
    routes: [
      // Splash
      GoRoute(
        path: RoutePath.splash,
        name: 'splash',
        pageBuilder: (_, __) => _noTransitionPage(const SplashScreen()),
      ),

      // Onboarding
      GoRoute(
        path: RoutePath.onboarding,
        name: 'onboarding',
        pageBuilder: (_, __) => _slidePage(const OnboardingScreen()),
      ),

      // Location permission
      GoRoute(
        path: RoutePath.locationPermission,
        name: 'locationPermission',
        pageBuilder: (_, __) => _slidePage(const LocationPermissionScreen()),
      ),

      // Login Home
      GoRoute(
        path: RoutePath.loginHome,
        name: 'loginHome',
        pageBuilder: (_, __) => _slidePage(const LoginHomeScreen()),
      ),

      // Login
      GoRoute(
        path: RoutePath.login,
        name: 'login',
        pageBuilder: (_, __) => _slidePage(const LoginScreen()),
      ),

      // Register
      GoRoute(
        path: RoutePath.register,
        name: 'register',
        pageBuilder: (_, __) => _slidePage(const RegisterScreen()),
      ),

      // Forgot password
      GoRoute(
        path: RoutePath.forgotPassword,
        name: 'forgotPassword',
        pageBuilder: (_, __) => _slidePage(const ForgotPasswordScreen()),
      ),

      // OTP — receives: ?email=xx&flow=verify|forgot_password
      GoRoute(
        path: RoutePath.otp,
        name: 'otp',
        pageBuilder: (_, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          final flow = state.uri.queryParameters['flow'] ?? 'verify';
          return _slidePage(OtpScreen(email: email, flow: flow));
        },
      ),

      // New password — receives: ?token=xx
      GoRoute(
        path: RoutePath.newPassword,
        name: 'newPassword',
        pageBuilder: (_, state) {
          final token = state.uri.queryParameters['token'] ?? '';
          return _slidePage(NewPasswordScreen(token: token));
        },
      ),

      // Password success
      GoRoute(
        path: RoutePath.passwordSuccess,
        name: 'passwordSuccess',
        pageBuilder: (_, __) => _fadePage(const PasswordSuccessScreen()),
      ),

      // Welcome — post-registration success, auto-navigates to enter details
      GoRoute(
        path: RoutePath.welcome,
        name: 'welcome',
        pageBuilder: (_, __) => _fadePage(const WelcomeScreen()),
      ),

      // Enter details (post-register profile setup)
      GoRoute(
        path: RoutePath.enterDetails,
        name: 'enterDetails',
        pageBuilder: (_, __) => _slidePage(const EnterDetailsScreen()),
      ),

      // ─── HOME ──────────────────────────────────────────────────────────
      GoRoute(
        path: RoutePath.home,
        name: 'home',
        pageBuilder: (_, __) => _slidePage(const HomeScreen()),
      ),

      GoRoute(
        path: RoutePath.homeFilter,
        name: 'homeFilter',
        pageBuilder: (_, __) => _slidePage(const HomeFilterScreen()),
      ),

      GoRoute(
        path: RoutePath.categories,
        name: 'categories',
        pageBuilder: (_, __) => _slidePage(const CategoriesScreen()),
      ),

      // ─── RESTAURANT ────────────────────────────────────────────────────
      GoRoute(
        path: RoutePath.restaurant,
        name: 'restaurant',
        pageBuilder: (_, __) => _slidePage(const RestaurantScreen()),
      ),

      GoRoute(
        path: RoutePath.restaurantDetails,
        name: 'restaurantDetails',
        pageBuilder: (_, __) => _slidePage(const RestaurantDetailsScreen()),
      ),

      GoRoute(
        path: RoutePath.restaurantReview,
        name: 'restaurantReview',
        pageBuilder: (_, __) => _slidePage(const RestaurantReviewScreen()),
      ),

      GoRoute(
        path: RoutePath.restaurantReply,
        name: 'restaurantReply',
        pageBuilder: (_, __) => _slidePage(const RestaurantReplyScreen()),
      ),

      GoRoute(
        path: RoutePath.customized,
        name: 'customized',
        pageBuilder: (_, __) => _slidePage(const CustomizedScreen()),
      ),

      GoRoute(
        path: RoutePath.addDish,
        name: 'addDish',
        pageBuilder: (_, __) => _slidePage(const AddDishScreen()),
      ),
    ],
  );
});

// ─── Page transition helpers ────────────────────────────────────────────────

/// No animation — used for splash/fade-in screens
CustomTransitionPage<void> _noTransitionPage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionsBuilder: (_, __, ___, child) => child,
  );
}

/// Slide from right — standard push transition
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

/// Fade — used for success/modal-like screens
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

// ─── Fallback error screen ───────────────────────────────────────────────────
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
