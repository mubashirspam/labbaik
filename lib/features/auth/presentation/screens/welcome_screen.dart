import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';

/// Post-registration welcome screen.
/// Auto-navigates to Enter Details after 3 seconds.
///
/// Figma node: 2729:14937
/// Layout: centered illustration | "Welcome to Labbaik" (22sp) | subtitle (16sp)
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    _autoNavigate();
  }

  Future<void> _autoNavigate() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) context.go(RoutePath.enterDetails);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Column(
            children: [
              const Spacer(flex: 2),
              // Figma: illustration with two-person silhouette + green tick badge
              const _WelcomeIllustration(),
              SizedBox(height: 40.h),
              // Figma: content — title + subtitle centered
              const _WelcomeContent(),
              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Illustration
// Figma: "Profile" group — two-tone silhouette + green tick (#6C9D1A) badge
// ─────────────────────────────────────────────────────────────────────────────
class _WelcomeIllustration extends StatelessWidget {
  const _WelcomeIllustration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 140.r,
          height: 140.r,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              'assets/images/ic_welcome.png',
              width: 90.r,
              height: 90.r,
              fit: BoxFit.contain,
              errorBuilder: (context, err, _) => Icon(
                Icons.person_outline_rounded,
                size: 72.r,
                color: AppColors.textBody,
              ),
            ),
          ),
        ),
        // Figma: green tick circle — same as password success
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
// Figma: "Welcome to Labbaik" 22sp 600 #121212 | subtitle 16sp 500 #6B768A
// ─────────────────────────────────────────────────────────────────────────────
class _WelcomeContent extends StatelessWidget {
  const _WelcomeContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'auth.welcome.title'.tr(),
          style: AppTextStyles.heading3,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 12.h),
        Text(
          'auth.welcome.subtitle'.tr(),
          style: AppTextStyles.bodyLarge.copyWith(fontSize: 16.sp, height: 1.5),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
