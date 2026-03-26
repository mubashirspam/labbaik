import 'package:flutter/material.dart';

/// All colors extracted directly from Figma (file: C1Md0OxcCHlxhXPQzJnHrz)
/// Design canvas: 360×800 | Brand: Labbaik
///
/// Usage:
///   Container(color: AppColors.primary)
///   Text('Hello', style: TextStyle(color: AppColors.textHeading))

abstract class AppColors {
  AppColors._();

  // ─────────────────────────────────────────
  //  Brand / Primary
  // ─────────────────────────────────────────
  /// Main red — buttons, active dots, highlights
  static const Color primary = Color(0xFFD71F1F);

  /// Slightly lighter red — hover/pressed states
  static const Color primaryLight = Color(0xFFE84040);

  /// Dark red — pressed/deep variant
  static const Color primaryDark = Color(0xFFAA1515);

  // ─────────────────────────────────────────
  //  Backgrounds
  // ─────────────────────────────────────────
  /// App-wide background
  static const Color background = Color(0xFFFFFFFF);

  /// Light surface cards, input fields
  static const Color surface = Color(0xFFF5F5F5);

  /// Sheet / modal background
  static const Color surfaceModal = Color(0xFFFFFFFF);

  // ─────────────────────────────────────────
  //  Text
  // ─────────────────────────────────────────
  /// Main headings — "Shop Online Products"
  static const Color textHeading = Color(0xFF121212);

  /// Body / secondary text — subtitles, descriptions
  static const Color textBody = Color(0xFF6B768A);

  /// Placeholder / hint text
  static const Color textHint = Color(0xFFADB5C2);

  /// Disabled text
  static const Color textDisabled = Color(0xFFBFC6CF);

  /// Text on primary buttons (white)
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  /// Text on light surfaces (dark)
  static const Color textPrimary = Color(0xFF121212);

  // ─────────────────────────────────────────
  //  Dividers & Borders
  // ─────────────────────────────────────────
  /// Divider lines — "or" separator on login
  static const Color divider = Color(0xFFDADCE0);

  /// Input field borders
  static const Color border = Color(0xFFDADCE0);

  /// Active input border
  static const Color borderFocused = Color(0xFFD71F1F);

  // ─────────────────────────────────────────
  //  Status / Semantic
  // ─────────────────────────────────────────
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);

  static const Color error = Color(0xFFD71F1F); // same as primary in this design
  static const Color errorLight = Color(0xFFFFEBEE);

  static const Color warning = Color(0xFFF57C00);
  static const Color warningLight = Color(0xFFFFF3E0);

  static const Color info = Color(0xFF1565C0);
  static const Color infoLight = Color(0xFFE3F2FD);

  // ─────────────────────────────────────────
  //  Page Indicator Dots
  // ─────────────────────────────────────────
  /// Active dot — onboarding / carousel
  static const Color dotActive = Color(0xFFD71F1F);

  /// Inactive dot
  static const Color dotInactive = Color(0xFFD5D9E0);

  // ─────────────────────────────────────────
  //  Social Login Buttons
  // ─────────────────────────────────────────
  /// Google / Apple button border (from Login screen)
  static const Color socialBorder = Color(0xFFDADCE0);
  static const Color socialBackground = Color(0xFFFFFFFF);

  // ─────────────────────────────────────────
  //  Input & Button States
  // ─────────────────────────────────────────
  /// Pill-shaped input field fill (from Figma: Enter Details, Login)
  static const Color inputBackground = Color(0xFFF2F5F8);

  /// Disabled primary button background
  static const Color buttonDisabled = Color(0xFFDFE4EA);

  // ─────────────────────────────────────────
  //  Overlay & Shadow
  // ─────────────────────────────────────────
  static const Color overlay = Color(0x80000000); // 50% black
  static const Color shadowColor = Color(0x1A000000); // 10% black

  // ─────────────────────────────────────────
  //  Transparent
  // ─────────────────────────────────────────
  static const Color transparent = Colors.transparent;

  // ─────────────────────────────────────────
  //  ColorScheme helper (used in AppTheme)
  // ─────────────────────────────────────────
  static ColorScheme get lightColorScheme => const ColorScheme.light(
        primary: primary,
        onPrimary: textOnPrimary,
        secondary: primaryLight,
        onSecondary: textOnPrimary,
        surface: surface,
        onSurface: textHeading,
        error: error,
        onError: textOnPrimary,
        outline: border,
      );
}