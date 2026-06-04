import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/utils/validators.dart';
import 'package:labbaik/core/widgets/app_button.dart';
import 'package:labbaik/core/widgets/app_text_field.dart';

import '../../../../core/router/route_path.dart';
import '../providers/auth_provider.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final email = _emailController.text.trim();
    final response = await ref
        .read(authNotifierProvider.notifier)
        .forgotPassword(email);

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (response.isCompleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('auth.forgot.otp_sent'.tr(namedArgs: {'email': email})),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 3),
        ),
      );
      final userId = response.data ?? '';
      context.push('${RoutePath.otp}?email=${Uri.encodeComponent(email)}&flow=forgot&userId=${Uri.encodeComponent(userId)}');
    } else if (response.isError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.error?.message ?? 'Failed to send reset email. Please try again.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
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

                      Text(
                        'auth.forgot.title'.tr(),
                        style: AppTextStyles.heading1,
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        'auth.forgot.subtitle'.tr(),
                        style: AppTextStyles.bodyLarge,
                      ),

                      SizedBox(height: 32.h),
                      Text("Email", style: AppTextStyles.titleLarge),
                      SizedBox(height: 15.h),
                      AppTextField(
                        controller: _emailController,
                        hint: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.emailOrPhone,
                        textInputAction: TextInputAction.done,
                      ),

                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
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
                            'Use the email associated with your account to reset your password',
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

              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                child: AppButton(
                  label: 'common.continue'.tr(),
                  onPressed: _isLoading ? null : _submit,
                  isLoading: _isLoading,
                ),
              ),

              SizedBox(height: AppSpacing.screenBottom),
            ],
          ),
        ),
      ),
    );
  }
}
