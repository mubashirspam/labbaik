import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/settings/l10n/l10n.dart';
import '../../../../core/theme/theme.dart';

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  /// Returns the locale for a given language map entry.
  static Locale _toLocale(Map<String, String> lang) {
    final parts = lang['code']!.split('-');
    return Locale(parts[0], parts[1]);
  }

  /// Returns the display name for the currently active locale.
  String _currentName(BuildContext context) {
    final active = context.locale;
    for (final lang in languages) {
      final locale = _toLocale(lang);
      if (locale.languageCode == active.languageCode &&
          locale.countryCode == active.countryCode) {
        return lang['name']!;
      }
    }
    return languages.first['name']!;
  }

  @override
  Widget build(BuildContext context) {
    final selectedName = _currentName(context);

    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: PopupMenuButton<String>(
        offset: Offset(-10.w, 25.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: BorderSide(color: AppColors.border),
        ),
        color: AppColors.background,
        elevation: 0,
        onSelected: (String code) {
          final parts = code.split('-');
          context.setLocale(Locale(parts[0], parts[1]));
        },
        itemBuilder: (BuildContext context) => languages
            .map(
              (lang) => PopupMenuItem<String>(
                value: lang['code']!,
                height: 30.h,
                child: _LanguageOption(
                  label: lang['name']!,
                  isSelected: selectedName == lang['name'],
                ),
              ),
            )
            .toList(),
        child: Container(
          width: 65.w,
          height: 36.h,
          padding: EdgeInsets.symmetric(horizontal: 9.w),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(5.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                'assets/icons/Language.svg',
                width: 20.r,
                height: 20.r,
                colorFilter: ColorFilter.mode(
                  AppColors.textHeading,
                  BlendMode.srcIn,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                size: 14.r,
                color: AppColors.textHeading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _LanguageOption({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isSelected ? AppColors.primary : AppColors.textHeading,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          if (isSelected)
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 6.r),
              ),
            )
          else
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 2.r),
              ),
            ),
        ],
      ),
    );
  }
}
