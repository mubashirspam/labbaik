import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_button.dart';

import '../../../../core/router/route_path.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  Future<void> _submit() async {
    context.push(RoutePath.otp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 22.h),
              InkWell(
                onTap: () => context.pop(),
                borderRadius: BorderRadius.circular(8.r),
                child: SvgPicture.asset("assets/icons/Back.svg"),
              ),

              SizedBox(height: AppSpacing.contentSpacing),

              SvgPicture.asset(width: 80.w, "assets/icons/Logo.svg"),

              SizedBox(height: AppSpacing.contentSpacing),

              Text('auth.forgot.title'.tr(), style: AppTextStyles.heading1),

              SizedBox(height: 8.h),

              Text('auth.forgot.subtitle'.tr(), style: AppTextStyles.bodyLarge),

              SizedBox(height: 32.h),
              _ContactMethodCard(
                iconAsset: 'assets/icons/gmail.svg',
                method: 'via Email',
                contact: 'thedar********@gmail.com',
                onTap: () {},
              ),

              SizedBox(height: 16.h),
              _ContactMethodCard(
                iconAsset: 'assets/icons/whatsapp.svg',
                method: 'via WhatsApp',
                contact: '+968  98***  ***21',
                onTap: () {},
              ),

              SizedBox(height: 24.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1.10.w,
                      color: const Color(0xFFFFC65D),
                    ),
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                ),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Info:',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text:
                            ' We can\'t seem to find the right whatsapp number address for you, resend the whatsapp that you have registered',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textHeading,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 24.h),

              AppButton(label: 'common.continue'.tr(), onPressed: _submit),

              SizedBox(height: AppSpacing.screenBottom),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactMethodCard extends StatelessWidget {
  final String iconAsset;
  final String method;
  final String contact;
  final VoidCallback onTap;

  const _ContactMethodCard({
    required this.iconAsset,
    required this.method,
    required this.contact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: double.infinity,
        height: 76.h,
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 16.h),
        decoration: ShapeDecoration(
          color: AppColors.inputBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: Row(
          children: [
            SvgPicture.asset(iconAsset, width: 26.r, height: 26.r),
            SizedBox(width: 25.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.textBody,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    contact,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textHeading,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
