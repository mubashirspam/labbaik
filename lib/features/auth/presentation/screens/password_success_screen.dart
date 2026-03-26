import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_button.dart';

/// Password changed success screen.
/// Shown after a successful password reset.
///
/// Figma node: 2729:14108
class PasswordSuccessScreen extends ConsumerWidget {
  const PasswordSuccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Column(
            children: [
              const Spacer(flex: 2),
              // Figma: password key illustration + green tick badge
              const _SuccessIllustration(),
              SizedBox(height: 40.h),
              const _SuccessContent(),
              const Spacer(flex: 3),
              AppButton(
                label: 'auth.password_success.back_btn'.tr(),
                onPressed: () => context.go(RoutePath.login),
              ),
              SizedBox(height: AppSpacing.screenBottom),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Illustration
// Figma: "password 1" frame 120×120 + green tick badge 50×50 at bottom-right
// ─────────────────────────────────────────────────────────────────────────────
class _SuccessIllustration extends StatelessWidget {
  const _SuccessIllustration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 120.r,
          height: 120.r,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          ),
          child: Center(
            child: Image.asset(
              'assets/images/ic_password_success.png',
              width: 72.r,
              height: 72.r,
              fit: BoxFit.contain,
              errorBuilder: (_, __, _) => Icon(
                Icons.lock_outlined,
                size: 56.r,
                color: AppColors.textBody,
              ),
            ),
          ),
        ),
        // Figma: green circle #6C9D1A with white check
        Container(
          width: 44.r,
          height: 44.r,
          decoration: const BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: EdgeInsets.all(3.r),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Color(0xFF6C9D1A),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.check_rounded,
                  color: AppColors.background,
                  size: 20.r,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Content
// Figma: "Password Changed" 22sp 600 #121212 | subtitle 16sp 500 #6B768A
// ─────────────────────────────────────────────────────────────────────────────
class _SuccessContent extends StatelessWidget {
  const _SuccessContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'auth.password_success.title'.tr(),
          style: AppTextStyles.heading3,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 12.h),
        Text(
          'auth.password_success.subtitle'.tr(),
          style: AppTextStyles.bodyLarge.copyWith(fontSize: 16.sp, height: 1.5),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
