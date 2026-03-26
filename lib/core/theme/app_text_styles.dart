import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

/// All TextStyles extracted from Figma (file: C1Md0OxcCHlxhXPQzJnHrz)
/// Fonts used: IBM Plex Sans (primary), SF Pro Text (system/status bar)
///
/// ⚠️  Requires flutter_screenutil initialized in main.dart:
///     ScreenUtilInit(designSize: Size(360, 800), ...)
///
/// Usage:
///   Text('Hello', style: AppTextStyles.heading1)
///   Text('Sub', style: AppTextStyles.body.copyWith(color: AppColors.primary))

abstract class AppTextStyles {
  AppTextStyles._();

  // Font families
  static const String _ibmPlexSans = 'IBMPlexSans';
  static const String _sfProText = 'SFProText';

  // ─────────────────────────────────────────
  //  Display / Hero (Onboarding)
  // ─────────────────────────────────────────

  /// 32sp Bold — "Shop Online\nProducts" (Welcome Screen)
  static TextStyle get heading1 => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 32.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textHeading,
        height: 1.2,
        letterSpacing: -0.5,
      );

  /// 28sp Bold — page-level headings
  static TextStyle get heading2 => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 28.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textHeading,
        height: 1.2,
      );

  /// 22sp SemiBold — section headings, "Lets you in"
  static TextStyle get heading3 => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 22.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textHeading,
        height: 1.3,
      );

  // ─────────────────────────────────────────
  //  Title (App bars, card titles)
  // ─────────────────────────────────────────

  /// 18sp SemiBold — app bar titles
  static TextStyle get titleLarge => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textHeading,
        height: 1.3,
      );

  /// 16sp SemiBold — card titles, button labels
  static TextStyle get titleMedium => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textHeading,
        height: 1.4,
      );

  /// 14sp SemiBold — small titles, labels
  static TextStyle get titleSmall => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textHeading,
        height: 1.4,
      );

  // ─────────────────────────────────────────
  //  Body
  // ─────────────────────────────────────────

  /// 14sp Medium — body text, descriptions
  /// "Discover amazing deals & Discounts at your fingertips"
  static TextStyle get bodyLarge => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textBody,
        height: 1.5,
      );

  /// 13sp Regular — secondary body
  static TextStyle get bodyMedium => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textBody,
        height: 1.5,
      );

  /// 12sp Regular — captions, helper text
  static TextStyle get bodySmall => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textBody,
        height: 1.4,
      );

  // ─────────────────────────────────────────
  //  Button Labels
  // ─────────────────────────────────────────

  /// 16sp SemiBold White — primary CTA "Get Started", "Continue with Email"
  static TextStyle get buttonPrimary => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textOnPrimary,
        height: 1.0,
        letterSpacing: 0.1,
      );

  /// 14sp SemiBold — secondary/outline button labels, "Google", "Apple"
  static TextStyle get buttonSecondary => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textHeading,
        height: 1.0,
      );

  /// 14sp Medium — text buttons, links
  static TextStyle get buttonText => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
        height: 1.0,
      );

  // ─────────────────────────────────────────
  //  Form / Input
  // ─────────────────────────────────────────

  /// 14sp Medium — input field text
  static TextStyle get inputText => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textHeading,
        height: 1.4,
      );

  /// 14sp Regular — input placeholder / hint
  static TextStyle get inputHint => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textHint,
        height: 1.4,
      );

  /// 12sp Medium — input field labels above field
  static TextStyle get inputLabel => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textBody,
        height: 1.3,
      );

  /// 11sp Regular — error text below field
  static TextStyle get inputError => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 11.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.error,
        height: 1.3,
      );

  // ─────────────────────────────────────────
  //  Navigation / Tab Bar
  // ─────────────────────────────────────────

  /// 10sp Medium — bottom nav labels
  static TextStyle get navLabel => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 10.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textBody,
        height: 1.0,
      );

  /// 10sp SemiBold — active nav label
  static TextStyle get navLabelActive => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 10.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        height: 1.0,
      );

  // ─────────────────────────────────────────
  //  Misc / Special
  // ─────────────────────────────────────────

  /// 10sp Medium — "or" divider text, "Create a Labbaik Account? Register"
  static TextStyle get caption => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 10.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textBody,
        height: 1.3,
      );

  /// 10sp Medium — register/login link inline spans
  static TextStyle get captionLink => TextStyle(
        fontFamily: _ibmPlexSans,
        fontSize: 10.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        decoration: TextDecoration.underline,
        height: 1.3,
      );

  /// 12sp Medium — Status bar (SF Pro Text)
  static TextStyle get statusBar => TextStyle(
        fontFamily: _sfProText,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textHeading,
        height: 1.0,
        letterSpacing: -0.12,
      );

  /// 11sp Medium — Language selector text
  static TextStyle get languageLabel => TextStyle(
        fontFamily: _sfProText,
        fontSize: 11.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textHeading,
        height: 1.0,
        letterSpacing: -0.12,
      );

  // ─────────────────────────────────────────
  //  Convenience overrides
  // ─────────────────────────────────────────

  /// heading1 in white — for use on dark/image backgrounds
  static TextStyle get heading1White =>
      heading1.copyWith(color: AppColors.textOnPrimary);

  /// bodyLarge in black — for darker contexts
  static TextStyle get bodyLargeDark =>
      bodyLarge.copyWith(color: AppColors.textHeading);
}
