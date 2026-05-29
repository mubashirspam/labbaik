import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_button.dart';
import 'package:labbaik/core/widgets/app_otp_field.dart';
import 'package:labbaik/features/auth/presentation/providers/otp_provider.dart';

class OtpScreen extends ConsumerWidget {
  final String email;
  final String flow;

  const OtpScreen({super.key, required this.email, required this.flow});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otpNotifier = ref.read(otpProvider.notifier);
    final otpState = ref.watch(otpProvider);

    ref.listen(otpProvider.select((s) => s.verifyResponse), (previous, next) {
      if (next.isCompleted &&
          next.data == true &&
          !(previous?.isCompleted ?? false)) {
        if (flow == 'register') {
          context.pushReplacement(RoutePath.login);
        } else {
          context.pushReplacement(RoutePath.newPassword);
        }
      } else if (next.isError && !(previous?.isError ?? false)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              next.error?.message ?? 'Verification failed. Please try again.',
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset("assets/icons/Back.svg"),
          onPressed: () => context.pushReplacement(RoutePath.login),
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
                'We will send you an One Time Passcode via this\n$email email address',
                style: AppTextStyles.bodyLarge,
              ),

              SizedBox(height: 32.h),

              AppOtpField(
                length: 4,
                onCompleted: otpNotifier.setOtp,
                onChanged: otpNotifier.setOtp,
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
                          onTap: () => otpNotifier.resend(),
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
                isLoading: otpState.verifyResponse.isLoading,
                onPressed: otpState.canVerify
                    ? () => otpNotifier.verify()
                    : null,
              ),

              SizedBox(height: AppSpacing.screenBottom),
            ],
          ),
        ),
      ),
    );
  }
}
