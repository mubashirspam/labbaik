import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../providers/auth_provider.dart';

class SocialLoginRow extends ConsumerWidget {
  const SocialLoginRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: _SocialButton(
            label: 'auth.common.google'.tr(),
            iconAsset: 'assets/icons/Google.svg',
            onTap: () async {
              try {
                final response = await ref
                    .read(authNotifierProvider.notifier)
                    .signInWithGoogle();

                if (response.isCompleted && context.mounted) {
                  context.go(RoutePath.dashboard(0));
                } else if (response.isError && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        response.error?.message ?? 'Google sign-in failed',
                      ),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Google sign-in failed: ${e.toString()}'),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              }
            },
          ),
        ),
        if (Platform.isIOS) SizedBox(width: 10.w),
        if (Platform.isIOS)
          Expanded(
            child: _SocialButton(
              label: 'auth.common.apple'.tr(),
              iconAsset: 'assets/icons/Apple.svg',
              onTap: () {},
            ),
          ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final String iconAsset;
  final VoidCallback? onTap;

  const _SocialButton({
    required this.label,
    required this.iconAsset,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.socialButtonHeight,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconAsset,
              width: 20.r,
              height: 20.r,
              errorBuilder: (_, _, _) => Icon(
                label == 'Google' ? Icons.g_mobiledata : Icons.apple,
                size: 20.r,
                color: AppColors.textHeading,
              ),
            ),
            SizedBox(width: 8.w),
            Text(label, style: AppTextStyles.buttonSecondary),
          ],
        ),
      ),
    );
  }
}
