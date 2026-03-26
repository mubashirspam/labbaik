import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_button.dart';
import 'package:labbaik/core/widgets/app_otp_field.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final String email;
  final String flow;

  const OtpScreen({super.key, required this.email, required this.flow});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  String _otp = '';

  void _onOtpCompleted(String value) {
    setState(() {
      _otp = value;
    });
  }

  void _onOtpChanged(String value) {
    setState(() {
      _otp = value;
    });
  }

  void _verify() {
    if (_otp.length < 4) return;

    context.push(RoutePath.newPassword);
  }

  void _resend() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset("assets/icons/Back.svg"),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 22.h),

              Text('Enter Verification Code', style: AppTextStyles.heading3),

              SizedBox(height: 8.h),

              Text(
                'We will send you an One Time Passcode via this\nmail@gmall.com email address',
                style: AppTextStyles.bodyLarge,
              ),

              SizedBox(height: 32.h),

              AppOtpField(
                length: 4,
                onCompleted: _onOtpCompleted,
                onChanged: _onOtpChanged,
              ),

              SizedBox(height: 24.h),

              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Not received code? ',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textHeading,
                        ),
                      ),
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: _resend,
                          child: Text(
                            'Resend',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              AppButton(
                label: 'Verify',
                onPressed: _otp.length == 4 ? _verify : null,
              ),

              SizedBox(height: AppSpacing.screenBottom),
            ],
          ),
        ),
      ),
    );
  }
}
