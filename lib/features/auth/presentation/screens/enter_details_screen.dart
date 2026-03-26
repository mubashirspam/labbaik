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


/// Post-registration profile details screen.
/// Collects first/last name, DOB, phone, gender, and offers preference.
///
/// Figma node: 2729:14439
class EnterDetailsScreen extends ConsumerStatefulWidget {
  const EnterDetailsScreen({super.key});

  @override
  ConsumerState<EnterDetailsScreen> createState() => _EnterDetailsScreenState();
}

class _EnterDetailsScreenState extends ConsumerState<EnterDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  String? _selectedGender; // 'male' | 'female'
  bool _receiveOffers = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _dobCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  String get _currentEmail =>
      ref.read(authProvider).state.currentUser?.email ?? '';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      _dobCtrl.text =
          '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final name =
        '${_firstNameCtrl.text.trim()} ${_lastNameCtrl.text.trim()}'.trim();

    await ref.read(authNotifierProvider).updateProfile(
          name: name.isNotEmpty ? name : null,
          phone: _phoneCtrl.text.trim().isNotEmpty
              ? _phoneCtrl.text.trim()
              : null,
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    final profileResp = ref.read(authProvider).state.profileUpdateResponse;
    if (profileResp.isError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              profileResp.error?.message ?? 'Failed to save details.'),
          backgroundColor: AppColors.error,
        ),
      );
    } else {
      context.go(RoutePath.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset("assets/icons/Back.svg"),
          onPressed: () => context.pop(),
        ),
      ),  
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppSpacing.screenTop),
               
                SizedBox(height: 24.h),
                // Figma: "Enter your details" 22sp 600 + subtitle 14sp gray
                _Header(),
                SizedBox(height: 32.h),
                // Figma: pill 324×56, hint "Enter First Name"
                AppTextField(
                  controller: _firstNameCtrl,
                  hint: 'auth.enter_details.first_name'.tr(),
                  validator: (v) => Validators.required(v, 'First name'),
                  textInputAction: TextInputAction.next,
                ),
                SizedBox(height: 16.h),
                // Figma: pill 324×56, hint "Enter Last Name"
                AppTextField(
                  controller: _lastNameCtrl,
                  hint: 'auth.enter_details.last_name'.tr(),
                  validator: (v) => Validators.required(v, 'Last name'),
                  textInputAction: TextInputAction.next,
                ),
                SizedBox(height: 16.h),
                // Figma: pill 324×56, calendar icon, hint "dd/mm/yyyy (Optional)"
                AppTextField(
                  controller: _dobCtrl,
                  hint: 'auth.enter_details.dob'.tr(),
                  readOnly: true,
                  onTap: _pickDate,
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
                SizedBox(height: 16.h),
                // Figma: pill 324×56, pre-filled email (read-only)
                AppTextField(
                  controller: TextEditingController(text: _currentEmail),
                  hint: 'Email',
                  readOnly: true,
                  enabled: false,
                  textInputAction: TextInputAction.next,
                ),
                SizedBox(height: 16.h),
                // Figma: pill 324×56, +968 code + flag + separator + phone input
                _PhoneField(controller: _phoneCtrl),
                SizedBox(height: 20.h),
                // Figma: two radio circles — Male | Female | (Optional)
                _GenderSelector(
                  selected: _selectedGender,
                  onSelected: (v) => setState(() => _selectedGender = v),
                ),
                SizedBox(height: 20.h),
                // Figma: checkbox + "Yes, I love to receive offers and discounts"
                _OffersRow(
                  value: _receiveOffers,
                  onChanged: (v) => setState(() => _receiveOffers = v ?? false),
                ),
                SizedBox(height: 32.h),
                AppButton(
                  label: 'auth.enter_details.save_btn'.tr(),
                  onPressed: _isLoading ? null : _save,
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

// ─────────────────────────────────────────────────────────────────────────────
// Header
// Figma: "Enter your details" 22sp 600 + "Please ensure your name matched..."
// ─────────────────────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('auth.enter_details.title'.tr(), style: AppTextStyles.heading3),
        SizedBox(height: 8.h),
        Text(
          'auth.enter_details.subtitle'.tr(),
          style: AppTextStyles.bodyLarge,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Phone field
// Figma: pill 324×56 — "+968" code + flag + vertical divider + number input
// ─────────────────────────────────────────────────────────────────────────────
class _PhoneField extends StatelessWidget {
  final TextEditingController controller;
  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 20.w),
          // Country code + flag
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '\u{1F1F4}\u{1F1F2}', // Oman flag emoji
                style: TextStyle(fontSize: 18.sp),
              ),
              SizedBox(width: 4.w),
              Text(
                '+968',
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
          SizedBox(width: 8.w),
          // Vertical divider
          Container(width: 1.w, height: 24.h, color: AppColors.border),
          SizedBox(width: 12.w),
          // Phone number input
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
              ),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Gender selector
// Figma: two radio circles 18×18 — "Male" | "Female" | "(Optional)"
// ─────────────────────────────────────────────────────────────────────────────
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
        Text('auth.enter_details.optional'.tr(), style: AppTextStyles.bodyLarge),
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
                color:
                    isSelected ? AppColors.primary : AppColors.border,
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

// ─────────────────────────────────────────────────────────────────────────────
// Offers checkbox
// Figma: "Yes, I love to receive offers and discounts" 14sp
// ─────────────────────────────────────────────────────────────────────────────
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
                borderRadius: BorderRadius.circular(4.r)),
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
