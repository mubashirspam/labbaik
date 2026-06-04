import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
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

class NewPasswordScreen extends ConsumerStatefulWidget {
  final String userId;

  const NewPasswordScreen({super.key, required this.userId});

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  bool get _has8Chars => _passwordCtrl.text.length >= 8;
  bool get _hasNumber => RegExp(r'\d').hasMatch(_passwordCtrl.text);
  bool get _hasUpperCase => RegExp(r'[A-Z]').hasMatch(_passwordCtrl.text);
  bool get _hasSpecialChar => RegExp(r'[!@#\$&*~^%]').hasMatch(_passwordCtrl.text);

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final response = await ref
        .read(authNotifierProvider.notifier)
        .resetPassword(userId: widget.userId, newPassword: _passwordCtrl.text);

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (response.isError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.error?.message ?? 'Failed to reset password.'),
          backgroundColor: AppColors.error,
        ),
      );
    } else {
      context.pushReplacement(RoutePath.passwordSuccess);
    }
  }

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
          child: Form(
            key: _formKey,
            onChanged: () => setState(() {}),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'auth.new_password.title'.tr(),
                        style: AppTextStyles.heading3,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'auth.new_password.subtitle'.tr(),
                        style: AppTextStyles.bodyLarge,
                      ),
                      SizedBox(height: 32.h),

                      AppTextField(
                        controller: _passwordCtrl,
                        hint: 'auth.new_password.password_hint'.tr(),
                        obscureText: _obscurePassword,
                        validator: Validators.password,
                        textInputAction: TextInputAction.next,
                        suffixIcon: _EyeToggle(
                          obscure: _obscurePassword,
                          onTap: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),

                      AppTextField(
                        controller: _confirmCtrl,
                        hint: 'auth.new_password.confirm_hint'.tr(),
                        obscureText: _obscureConfirm,
                        validator: Validators.confirmPassword(
                          _passwordCtrl.text,
                        ),
                        textInputAction: TextInputAction.done,
                        suffixIcon: _EyeToggle(
                          obscure: _obscureConfirm,
                          onTap: () => setState(
                            () => _obscureConfirm = !_obscureConfirm,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),

                      _PasswordHints(
                        has8Chars: _has8Chars,
                        hasNumber: _hasNumber,
                        hasUpperCase: _hasUpperCase,
                        hasSpecialChar: _hasSpecialChar,
                      ),
                    ],
                  ),
                ),

                AppButton(
                  label: 'auth.new_password.btn'.tr(),
                  onPressed: _isLoading ? null : _submit,
                  isLoading: _isLoading,
                ),
                SizedBox(height: AppSpacing.screenBottom),
              ],
            ),
          ),
        ),
      ),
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

class _PasswordHints extends StatelessWidget {
  final bool has8Chars;
  final bool hasNumber;
  final bool hasUpperCase;
  final bool hasSpecialChar;

  const _PasswordHints({
    required this.has8Chars,
    required this.hasNumber,
    required this.hasUpperCase,
    required this.hasSpecialChar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        _HintRow(label: 'auth.new_password.hint_8_chars'.tr(), met: has8Chars),
        _HintRow(label: 'auth.new_password.hint_number'.tr(), met: hasNumber),
        _HintRow(label: 'auth.new_password.hint_upper_case'.tr(), met: hasUpperCase),
        _HintRow(label: 'auth.new_password.hint_special_char'.tr(), met: hasSpecialChar),
      ],
    );
  }
}

class _HintRow extends StatelessWidget {
  final String label;
  final bool met;

  const _HintRow({required this.label, required this.met});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.check,
          size: 16.r,
          color: met ? AppColors.success : AppColors.textHint,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodyLarge.copyWith(
              color: met ? AppColors.success : AppColors.textBody,
              fontSize: 12.sp,
            ),
          ),
        ),
      ],
    );
  }
}
