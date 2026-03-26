import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Spacing & sizing tokens extracted from Figma (file: C1Md0OxcCHlxhXPQzJnHrz)
/// Design canvas: 360×800 px
///
/// Usage:
///   Padding(padding: EdgeInsets.all(AppSpacing.md))
///   SizedBox(height: AppSpacing.lg)

abstract class AppSpacing {
  AppSpacing._();

  // ─────────────────────────────────────────
  //  Base scale (from Figma measurements)
  // ─────────────────────────────────────────
  static double get xxs => 4.w;   // 4px
  static double get xs  => 6.w;   // 6px  — dot size, small gaps
  static double get sm  => 8.w;   // 8px
  static double get md  => 16.w;  // 16px — standard horizontal padding
  static double get lg  => 20.w;  // 20px — screen edge padding (left: 20)
  static double get xl  => 24.w;  // 24px — section gaps
  static double get xxl => 32.w;  // 32px — large section spacing
  static double get xxxl => 48.w; // 48px — very large gaps

  // ─────────────────────────────────────────
  //  Screen Padding (from Figma)
  // ─────────────────────────────────────────
  /// Horizontal screen edge padding (left: 18-20 in Figma)
  static double get screenH => 18.w;

  /// Top padding for content area
  static double get screenTop => 16.h;

  /// Bottom padding (above home indicator)
  static double get screenBottom => 24.h;

  // ─────────────────────────────────────────
  //  Component Specific
  // ─────────────────────────────────────────

  /// Primary button height — 52h (Figma: height 52)
  static double get buttonHeight => 52.h;

  /// Primary button border radius — 50r (pill shape)
  static double get buttonRadius => 50.r;

  /// Social login button height — 52h
  static double get socialButtonHeight => 52.h;

  /// Social button border radius — 8r
  static double get socialButtonRadius => 8.r;

  /// Input field height — 48h
  static double get inputHeight => 48.h;

  /// Input border radius — 8r
  static double get inputRadius => 8.r;

  /// Card border radius — 12r
  static double get cardRadius => 12.r;

  /// Small chip/tag border radius — 6r
  static double get chipRadius => 6.r;

  /// Language selector border radius — 5r (from Figma: borderRadius 5)
  static double get languageSelectorRadius => 5.r;

  /// Language selector height — 36h
  static double get languageSelectorHeight => 36.h;

  // ─────────────────────────────────────────
  //  Icon sizes
  // ─────────────────────────────────────────
  static double get iconXs  => 16.r;
  static double get iconSm  => 20.r;
  static double get iconMd  => 24.r;
  static double get iconLg  => 32.r;
  static double get iconXl  => 48.r;

  // ─────────────────────────────────────────
  //  Logo sizes (from Figma: Logo frame 205×148)
  // ─────────────────────────────────────────
  static double get logoWidth  => 180.w;
  static double get logoHeight => 130.h;

  // ─────────────────────────────────────────
  //  Elevation / Shadow
  // ─────────────────────────────────────────
  static double get elevationNone  => 0;
  static double get elevationLow   => 2;
  static double get elevationMid   => 4;
  static double get elevationHigh  => 8;

  // ─────────────────────────────────────────
  //  Vertical spacing helpers (common gaps from Figma)
  // ─────────────────────────────────────────
  /// 25h — gap between title and subtitle (Figma: spacing: 25)
  static double get contentSpacing => 25.h;

  /// Gap between buttons on login screen
  static double get buttonGap => 10.h;
}
