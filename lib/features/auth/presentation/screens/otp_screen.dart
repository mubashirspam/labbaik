import 'package:easy_localization/easy_localization.dart';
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

class OtpScreen extends ConsumerStatefulWidget {
  final String email;
  final String flow;
  final String userId;

  const OtpScreen({
    super.key,
    required this.email,
    required this.flow,
    this.userId = '',
  });

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(otpProvider.notifier).init(widget.email, widget.flow, userId: widget.userId);
      ref.read(otpTimerProvider.notifier).start();
    });
  }

  Future<void> _resend() async {
    final otpNotifier = ref.read(otpProvider.notifier);
    await otpNotifier.resend();
    if (!mounted) return;
    final resendResponse = ref.read(otpProvider).resendResponse;
    if (resendResponse.isCompleted) {
      ref.read(otpTimerProvider.notifier).reset();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('auth.forgot.otp_sent'.tr(namedArgs: {'email': widget.email})),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 3),
        ),
      );
    } else if (resendResponse.isError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(resendResponse.error?.message ?? 'Failed to resend code.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final otpNotifier = ref.read(otpProvider.notifier);
    final otpState = ref.watch(otpProvider);
    final timerSeconds = ref.watch(otpTimerProvider);
    final canResend = timerSeconds == 0;

    ref.listen(otpProvider.select((s) => s.verifyResponse), (previous, next) {
      if (next.isCompleted &&
          next.data == true &&
          !(previous?.isCompleted ?? false)) {
        if (widget.flow == 'register') {
          context.pushReplacement(RoutePath.login);
        } else {
          final userId = ref.read(otpProvider).userId;
          context.pushReplacement('${RoutePath.newPassword}?userId=${Uri.encodeComponent(userId)}');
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

              Text('auth.otp.title'.tr(), style: AppTextStyles.heading3),

              SizedBox(height: 8.h),

              Text(
                'auth.otp.subtitle'.tr(namedArgs: {'email': widget.email}),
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
                child: canResend
                    ? Text.rich(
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
                                onTap: otpState.resendResponse.isLoading
                                    ? null
                                    : _resend,
                                child: Text(
                                  'auth.otp.resend_link'.tr(),
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: otpState.resendResponse.isLoading
                                        ? AppColors.textHint
                                        : AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Text(
                        '${'auth.otp.resend_prefix'.tr()}${timerSeconds}s',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textHint,
                        ),
                      ),
              ),

              const Spacer(),

              AppButton(
                label: 'auth.otp.verify_btn'.tr(),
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
