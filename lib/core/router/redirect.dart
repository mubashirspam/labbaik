import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/features/auth/auth.dart';
import 'route_path.dart';

String? get initialDeeplink => _initialDeeplink;
String? _initialDeeplink;

String? handleRedirect(BuildContext context, GoRouterState state) {
  final isAuthenticated = ProviderScope.containerOf(
    context,
  ).read(authNotifierProvider).isAuthenticated;
  final path = state.matchedLocation;

  if (path == RoutePath.splash) return null;

  if (!isAuthenticated && !_publicRoutes.contains(path)) {
    return RoutePath.login;
  }

  if (isAuthenticated && _publicRoutes.contains(path)) {
    return RoutePath.dashboard(0);
  }

  return null;
}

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
  
};
