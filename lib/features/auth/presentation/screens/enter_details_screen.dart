import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/app_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/utils/validators.dart';
import 'package:labbaik/core/widgets/app_button.dart';
import 'package:labbaik/core/widgets/app_text_field.dart';
import 'package:labbaik/features/auth/auth.dart';
import '../../domain/entities/country.dart';
import '../widgets/calender_widget.dart';

class EnterDetailsScreen extends ConsumerWidget {
  final String email;
  const EnterDetailsScreen({super.key, required this.email});

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final picked = await showAppCalendar(
      context: context,
      initialDate: DateTime(2000),
    );
    if (picked != null) {
      final dateStr =
          '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      ref.read(profileNotifierProvider.notifier).setDob(dateStr);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(profileNotifierProvider);
    final formNotifier = ref.read(profileNotifierProvider.notifier);

    ref.listen(profileNotifierProvider.select((s) => s.profileUpdateResponse), (
      previous,
      next,
    ) {
      if (next.isLoading) return;
      if (next.isError && !(previous?.isError ?? false)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error?.message ?? 'Failed to save details.'),
            backgroundColor: AppColors.error,
          ),
        );
      } else if (next.isCompleted && !(previous?.isCompleted ?? false)) {
        context.go(RoutePath.welcome);
      }
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        // leading: IconButton(
        //   icon: SvgPicture.asset("assets/icons/Back.svg"),
        //   onPressed: () => context.pop(),
        // ),
        actions: [
          TextButton(
            onPressed: () {
              context.go(RoutePath.welcome);
            },
            child: Text("Skip"),
          ),
          SizedBox(width: AppSpacing.screenH),
        ],
      ),
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Form(
            key: formNotifier.formKey,
            child: Column(
              spacing: AppSpacing.lg,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(),

                AppTextField(
                  controller: formNotifier.firstNameCtrl,
                  hint: 'auth.enter_details.first_name'.tr(),
                  validator: (v) => Validators.required(v, 'First name'),
                  textInputAction: TextInputAction.next,
                ),

                AppTextField(
                  controller: formNotifier.lastNameCtrl,
                  hint: 'auth.enter_details.last_name'.tr(),
                  validator: (v) => Validators.required(v, 'Last name'),
                  textInputAction: TextInputAction.next,
                ),

                AppTextField(
                  controller: formNotifier.dobCtrl,
                  hint: 'auth.enter_details.dob'.tr(),
                  readOnly: true,
                  onTap: () => _pickDate(context, ref),
                  textInputAction: TextInputAction.next,
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: Icon(
                      Icons.calendar_today_outlined,
                      size: AppSpacing.iconSm,
                      color: AppColors.textHint,
                    ),
                  ),
                ),

                AppTextField(
                  controller: TextEditingController(text: email),
                  hint: 'Email',
                  readOnly: true,
                  enabled: false,
                  textInputAction: TextInputAction.next,
                ),

                _PhoneField(controller: formNotifier.phoneCtrl),

                _GenderSelector(
                  selected: formState.gender,
                  onSelected: formNotifier.setGender,
                ),

                _OffersRow(
                  value: formState.receiveOffers,
                  onChanged: formNotifier.setReceiveOffers,
                ),
                SizedBox(height: 1.h),
                AppButton(
                  label: 'auth.enter_details.save_btn'.tr(),
                  onPressed: formState.isLoading
                      ? () {}
                      : () => formNotifier.submit(email),
                  isLoading: formState.isLoading,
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

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: AppSpacing.sm),

        Text('auth.enter_details.title'.tr(), style: AppTextStyles.heading3),
      ],
    );
  }
}

class _PhoneField extends ConsumerWidget {
  final TextEditingController controller;
  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(profileNotifierProvider);

    return Container(
      height: 56.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 20.w),

          GestureDetector(
            onTap: () async {
              final result = await context.push<Country>(
                RoutePath.selectCountry,
              );
              if (result != null) {
                ref.read(profileNotifierProvider.notifier).setCountry(result);
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formState.selectedCountry.flag,
                  style: TextStyle(fontSize: 18.sp),
                ),
                SizedBox(width: 4.w),
                Text(
                  formState.selectedCountry.dialCode,
                  style: AppTextStyles.inputText.copyWith(
                    color: AppColors.textBody,
                  ),
                ),
                SizedBox(width: 6.w),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 16.r,
                  color: AppColors.textHint,
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),

          Container(width: 1.w, height: 24.h, color: AppColors.border),
          SizedBox(width: 12.w),

          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              style: AppTextStyles.inputText,
              decoration: InputDecoration(
                hintText: 'auth.enter_details.phone'.tr(),
                hintStyle: AppTextStyles.inputHint,
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                errorBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }
}

class _GenderSelector extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelected;

  const _GenderSelector({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _GenderOption(
          label: 'auth.enter_details.male'.tr(),
          value: 'male',
          selected: selected,
          onSelected: onSelected,
        ),
        SizedBox(width: 24.w),
        _GenderOption(
          label: 'auth.enter_details.female'.tr(),
          value: 'female',
          selected: selected,
          onSelected: onSelected,
        ),
        SizedBox(width: 8.w),
        Text(
          'auth.enter_details.optional'.tr(),
          style: AppTextStyles.bodyLarge,
        ),
      ],
    );
  }
}

class _GenderOption extends StatelessWidget {
  final String label;
  final String value;
  final String? selected;
  final ValueChanged<String> onSelected;

  const _GenderOption({
    required this.label,
    required this.value,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selected == value;
    return GestureDetector(
      onTap: () => onSelected(value),
      child: Row(
        children: [
          Container(
            width: 18.r,
            height: 18.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: isSelected ? 5.w : 1.5.w,
              ),
              color: AppColors.background,
            ),
          ),
          SizedBox(width: 6.w),
          Text(label, style: AppTextStyles.bodyLargeDark),
        ],
      ),
    );
  }
}

class _OffersRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const _OffersRow({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 18.r,
          height: 18.r,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
            activeColor: AppColors.primary,
            side: BorderSide(color: AppColors.border, width: 1.5.w),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            'auth.enter_details.offers'.tr(),
            style: AppTextStyles.bodyLarge,
          ),
        ),
      ],
    );
  }
}
