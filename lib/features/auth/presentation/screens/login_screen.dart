import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/utils/validators.dart';
import 'package:labbaik/core/widgets/app_button.dart';
import 'package:labbaik/core/widgets/app_text_field.dart';
import 'package:labbaik/features/auth/auth.dart';
import 'package:labbaik/features/auth/presentation/widgets/language_selector_widget.dart';
import 'package:labbaik/features/auth/presentation/widgets/social_login_row.dart';
import '../providers/login_form_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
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

              _LoginForm(),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                child: const _BottomSheet(),
              ),
            ],
          ),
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
        padding: .only(top: 22.h),
        child: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          spacing: AppSpacing.contentSpacing,
          children: [
            InkWell(
              onTap: () => context.pushReplacement(RoutePath.loginHome),
              child: SvgPicture.asset("assets/icons/Back.svg"),
            ),
            SvgPicture.asset(width: 80.w, "assets/icons/Logo.svg"),
            Text('auth.login.login'.tr(), style: AppTextStyles.heading1),
          ],
        ),
      ),
    );
  }
}

class _LoginForm extends ConsumerWidget {
  const _LoginForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formNotifier = ref.read(loginFormProvider.notifier);
    final formState = ref.watch(loginFormProvider);

    ref.listen(authNotifierProvider, (previous, next) {
      if (next.rememberMeCredentials != null &&
          (previous?.rememberMeCredentials == null)) {
        final (email, password) = next.rememberMeCredentials!;
        formNotifier.loadCredentials(email, password);
      }
    });

    Future.microtask(
      () => ref.read(authNotifierProvider.notifier).checkRememberMe(),
    );

    Future<void> login() async {
      if (!formNotifier.formKey.currentState!.validate()) return;

      await ref
          .read(loginFormProvider.notifier)
          .login(
            email: formState.email.trim(),
            password: formState.password,
            rememberMe: formState.rememberMe,
          );
    }

    final isLoading = ref.watch(
      loginFormProvider.select((s) => s.loginResponse.isLoading),
    );

    ref.listen(loginFormProvider.select((s) => s.loginResponse), (
      previous,
      next,
    ) {
      if (next.isCompleted &&
          next.data != null &&
          !(previous?.isCompleted ?? false)) {
        final firstName = next.data!.firstName;
        log("First name: $firstName");
        if (firstName == null || firstName.isEmpty) {
          log("Redirecting to enter details");
          GoRouter.of(context).go(RoutePath.enterDetails(next.data!.email));
        } else {
          log("Redirecting to dashboard");
          GoRouter.of(context).go(RoutePath.dashboard(0));
        }
      } else if (next.isError && !(previous?.isError ?? false)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              next.error?.message ?? 'Login failed. Please try again.',
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
        vertical: 24.h,
      ),
      child: Form(
        key: formNotifier.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              controller: formNotifier.emailController,
              hint: 'auth.login.email_hint'.tr(),
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: 16.h),
            AppTextField(
              controller: formNotifier.passwordController,
              hint: 'auth.login.password_hint'.tr(),
              obscureText: formState.obscurePassword,
              validator: Validators.password,
              textInputAction: TextInputAction.done,
              suffixIcon: _EyeToggle(
                obscure: formState.obscurePassword,
                onTap: formNotifier.togglePasswordVisibility,
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: formNotifier.toggleRememberMe,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 18.r,
                        height: 18.r,
                        child: Checkbox(
                          value: formState.rememberMe,
                          onChanged: (_) => formNotifier.toggleRememberMe(),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          activeColor: AppColors.primary,
                          side: BorderSide(
                            color: AppColors.border,
                            width: 1.5.w,
                          ),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'auth.login.remember_me'.tr(),
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => context.push(RoutePath.forgotPassword),
                  child: Text(
                    'auth.login.forgot_password'.tr(),
                    style: AppTextStyles.inputText,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            AppButton(
              variant: AppButtonVariant.primary,
              label: 'auth.login.login'.tr(),
              onPressed: formState.canSubmit ? login : null,
              isLoading: isLoading,
            ),
            SizedBox(height: 15.h),
          ],
        ),
      ),
    );
  }
}

class _BottomSheet extends StatelessWidget {
  const _BottomSheet();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _OrDivider(),
        SizedBox(height: 20.h),
        SocialLoginRow(),
        SizedBox(height: 20.h),
        _RegisterLink(),
        SizedBox(height: 10.h),
      ],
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
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _EyeToggle extends StatelessWidget {
  final bool obscure;
  final VoidCallback onTap;

  const _EyeToggle({required this.obscure, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(right: 16.w),
        child: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: AppSpacing.iconSm,
          color: AppColors.textHint,
        ),
      ),
    );
  }
}
