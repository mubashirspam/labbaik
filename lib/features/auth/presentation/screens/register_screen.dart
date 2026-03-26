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

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  }

  @override
  Widget build(BuildContext context) {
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

              _RegisterForm(),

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
              onTap: () => context.pop(),
              child: SvgPicture.asset("assets/icons/Back.svg"),
            ),
            SvgPicture.asset(width: 80.w, "assets/icons/Logo.svg"),
            Text('auth.register.title'.tr(), style: AppTextStyles.heading1),
          ],
        ),
      ),
    );
  }
}

class _RegisterForm extends ConsumerStatefulWidget {
  const _RegisterForm();

  @override
  ConsumerState<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<_RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(authNotifierProvider)
        .login(email: _emailCtrl.text.trim(), password: _passwordCtrl.text);
  }

  bool get _canSubmit =>
      _emailCtrl.text.isNotEmpty && _passwordCtrl.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authProvider).state.loginResponse.isLoading;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
        vertical: 24.h,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                controller: _emailCtrl,
                onChanged: (_) => setState(() {}),
                hint: 'auth.login.email_hint'.tr(),
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: _passwordCtrl,
                onChanged: (_) => setState(() {}),
                hint: 'auth.login.password_hint'.tr(),
                obscureText: _obscurePassword,
                validator: Validators.password,
                textInputAction: TextInputAction.done,
                suffixIcon: _EyeToggle(
                  obscure: _obscurePassword,
                  onTap: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  SizedBox(
                    width: 18.r,
                    height: 18.r,
                    child: Checkbox(
                      value: true,
                      onChanged: (value) {},
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      activeColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary, width: 1.5.w),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'I Agree to ',
                            style: AppTextStyles.bodyLarge,
                          ),
                          WidgetSpan(
                            child: GestureDetector(
                              onTap: () {
                                // TODO: Navigate to Terms of Use
                              },
                              child: Text(
                                'Terms of Use',
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          TextSpan(
                            text: ' and ',
                            style: AppTextStyles.bodyLarge,
                          ),
                          WidgetSpan(
                            child: GestureDetector(
                              onTap: () {
                                // TODO: Navigate to Privacy Policy
                              },
                              child: Text(
                                'Privacy Policy',
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              AppButton(
                variant: AppButtonVariant.primary,
                label: 'auth.register.btn'.tr(),
                onPressed: _canSubmit ? _login : null,
                isLoading: isLoading,
              ),
            ],
          ),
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
      mainAxisSize: .min,
      spacing: AppSpacing.contentSpacing,
      children: [
        const _OrDivider(),

        SocialLoginRow(),

        _LoginLink(),
        _VendorLink(),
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

class _LoginLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'auth.register.have_account'.tr(),
          style: AppTextStyles.buttonSecondary,
        ),
        GestureDetector(
          onTap: () => context.push(RoutePath.login),
          child: Text(
            'auth.register.login_link'.tr(),
            style: AppTextStyles.buttonSecondary.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _VendorLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Become a Vendor? ',
            style: AppTextStyles.buttonSecondary,
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: () {
                // TODO: Navigate to vendor registration
              },
              child: Text(
                'Register',
                style: AppTextStyles.buttonSecondary.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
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
