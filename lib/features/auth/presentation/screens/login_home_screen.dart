import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/features/auth/auth.dart';
import 'package:labbaik/features/auth/presentation/widgets/language_selector_widget.dart';
import 'package:labbaik/features/auth/presentation/widgets/social_login_row.dart';

class LoginHomeScreen extends ConsumerStatefulWidget {
  const LoginHomeScreen({super.key});

  @override
  ConsumerState<LoginHomeScreen> createState() => _LoginHomeScreenState();
}

class _LoginHomeScreenState extends ConsumerState<LoginHomeScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  }

  void _listenToAuthState(AuthState state) {
    final loginResponse = state.loginResponse;

    if (loginResponse.isCompleted && loginResponse.data != null) {
      context.go(RoutePath.home);
    } else if (loginResponse.isError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loginResponse.error?.message ?? 'Login failed'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider).state;

    ref.listen<AuthState>(
      Provider((ref) => ref.watch(authProvider).state),
      (_, next) => _listenToAuthState(next),
    );

    final isLoading = authState.isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .start,
                children: [_HeadLogo(), LanguageSelector()],
              ),
            ),

            Expanded(child: const _Illustration()),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: _BottomSheet(isLoading: isLoading),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeadLogo extends StatelessWidget {
  const _HeadLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: .only(top: 32.h, bottom: 10.h),
        child: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          spacing: AppSpacing.contentSpacing,
          children: [
            SvgPicture.asset(width: 80.w, "assets/icons/Logo.svg"),
            Text('auth.login.lets_you_in'.tr(), style: AppTextStyles.heading1),
          ],
        ),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  const _Illustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Image.asset(
            'assets/images/onboarding_bg.png',
            fit: BoxFit.fitWidth,
            alignment: Alignment.bottomCenter,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
          Image.asset(
            'assets/images/login_bike.png',
            fit: BoxFit.fitWidth,
            alignment: Alignment.bottomCenter,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _BottomSheet extends ConsumerWidget {
  final bool isLoading;

  const _BottomSheet({required this.isLoading});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SocialLoginRow(),

          SizedBox(height: 24.h),

          const _OrDivider(),

          SizedBox(height: 24.h),

          SizedBox(
            width: double.infinity,
            height: AppSpacing.buttonHeight,
            child: ElevatedButton(
              onPressed: isLoading ? null : () => context.push(RoutePath.login),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF070F2F),
              ),
              child: isLoading
                  ? SizedBox(
                      width: 20.r,
                      height: 20.r,
                      child: const CircularProgressIndicator(
                        color: AppColors.textOnPrimary,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'auth.login.continue_email'.tr(),
                      style: AppTextStyles.buttonPrimary,
                    ),
            ),
          ),

          SizedBox(height: 20.w),

          _RegisterLink(),
          SizedBox(height: 10.w),
        ],
      ),
    );
  }
}


class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text('auth.common.or'.tr(), style: AppTextStyles.caption),
        ),
        Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
      ],
    );
  }
}

class _RegisterLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'auth.login.no_account'.tr(),
          style: AppTextStyles.buttonSecondary,
        ),
        GestureDetector(
          onTap: () => context.push(RoutePath.register),
          child: Text(
            'auth.login.register_link'.tr(),
            style: AppTextStyles.buttonSecondary.copyWith(
              decoration: TextDecoration.underline,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
