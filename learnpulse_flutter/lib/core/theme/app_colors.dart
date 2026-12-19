// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Semantic mastery bands defined by LearnPulse's deterministic mastery engine.
enum MasteryBand {
  unassessed,
  critical,
  developing,
  proficient,
  mastered,
}

/// Design system color palette for LearnPulse.
///
/// Uses an intentional academic-SaaS slate & indigo palette with high-contrast
/// semantic mastery tokens designed for WCAG AA readability in light and dark modes.
abstract final class AppPalette {
  // Brand
  static const Color indigo50 = Color(0xFFEEF2FF);
  static const Color indigo100 = Color(0xFFE0E7FF);
  static const Color indigo500 = Color(0xFF4F46E5);
  static const Color indigo600 = Color(0xFF4338CA);
  static const Color indigo700 = Color(0xFF3730A3);
  static const Color indigo300 = Color(0xFFA5B4FC);
  static const Color indigo400 = Color(0xFF818CF8);

  // Secondary Accent (Teal)
  static const Color teal50 = Color(0xFFF0FDFA);
  static const Color teal500 = Color(0xFF0D9488);
  static const Color teal600 = Color(0xFF0F766E);
  static const Color teal300 = Color(0xFF5EEAD4);

  // Light Neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubtle = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightBorderStrong = Color(0xFFCBD5E1);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextMuted = Color(0xFF64748B);

  // Dark Neutrals
  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkSurfaceSubtle = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF1F2937);
  static const Color darkBorderStrong = Color(0xFF334155);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextMuted = Color(0xFF94A3B8);

  // Semantic Status
  static const Color success = Color(0xFF15803D);
  static const Color successBgLight = Color(0xFFDCFCE7);
  static const Color successBgDark = Color(0xFF052E16);
  static const Color successTextDark = Color(0xFF86EFAC);

  static const Color warning = Color(0xFFB45309);
  static const Color warningBgLight = Color(0xFFFEF3C7);
  static const Color warningBgDark = Color(0xFF451A03);
  static const Color warningTextDark = Color(0xFFFCD34D);

  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerBgLight = Color(0xFFFEE2E2);
  static const Color dangerBgDark = Color(0xFF450A0A);
  static const Color dangerTextDark = Color(0xFFFCA5A5);

  static const Color info = Color(0xFF1D4ED8);
  static const Color infoBgLight = Color(0xFFDBEAFE);
  static const Color infoBgDark = Color(0xFF172554);
  static const Color infoTextDark = Color(0xFF93C5FD);
}

/// ThemeExtension carrying LearnPulse semantic surfaces, borders, and mastery colors.
@immutable
class LearnPulseColors extends ThemeExtension<LearnPulseColors> {
  const LearnPulseColors({
    required this.background,
    required this.surface,
    required this.surfaceSubtle,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.brand,
    required this.brandSubtle,
    required this.accent,
    required this.success,
    required this.successBackground,
    required this.warning,
    required this.warningBackground,
    required this.danger,
    required this.dangerBackground,
    required this.info,
    required this.infoBackground,
  });

  final Color background;
  final Color surface;
  final Color surfaceSubtle;
  final Color border;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color brand;
  final Color brandSubtle;
  final Color accent;
  final Color success;
  final Color successBackground;
  final Color warning;
  final Color warningBackground;
  final Color danger;
  final Color dangerBackground;
  final Color info;
  final Color infoBackground;

  static const LearnPulseColors light = LearnPulseColors(
    background: AppPalette.lightBackground,
    surface: AppPalette.lightSurface,
    surfaceSubtle: AppPalette.lightSurfaceSubtle,
    border: AppPalette.lightBorder,
    borderStrong: AppPalette.lightBorderStrong,
    textPrimary: AppPalette.lightTextPrimary,
    textSecondary: AppPalette.lightTextSecondary,
    textMuted: AppPalette.lightTextMuted,
    brand: AppPalette.indigo500,
    brandSubtle: AppPalette.indigo50,
    accent: AppPalette.teal500,
    success: AppPalette.success,
    successBackground: AppPalette.successBgLight,
    warning: AppPalette.warning,
    warningBackground: AppPalette.warningBgLight,
    danger: AppPalette.danger,
    dangerBackground: AppPalette.dangerBgLight,
    info: AppPalette.info,
    infoBackground: AppPalette.infoBgLight,
  );

  static const LearnPulseColors dark = LearnPulseColors(
    background: AppPalette.darkBackground,
    surface: AppPalette.darkSurface,
    surfaceSubtle: AppPalette.darkSurfaceSubtle,
    border: AppPalette.darkBorder,
    borderStrong: AppPalette.darkBorderStrong,
    textPrimary: AppPalette.darkTextPrimary,
    textSecondary: AppPalette.darkTextSecondary,
    textMuted: AppPalette.darkTextMuted,
    brand: AppPalette.indigo400,
    brandSubtle: Color(0xFF1E1B4B),
    accent: AppPalette.teal300,
    success: AppPalette.successTextDark,
    successBackground: AppPalette.successBgDark,
    warning: AppPalette.warningTextDark,
    warningBackground: AppPalette.warningBgDark,
    danger: AppPalette.dangerTextDark,
    dangerBackground: AppPalette.dangerBgDark,
    info: AppPalette.infoTextDark,
    infoBackground: AppPalette.infoBgDark,
  );

  /// Returns accessible foreground and background colors for a [MasteryBand].
  ({Color foreground, Color background, Color border}) masteryStyle(
    MasteryBand band,
  ) {
    return switch (band) {
      MasteryBand.unassessed => (
        foreground: textSecondary,
        background: surfaceSubtle,
        border: borderStrong,
      ),
      MasteryBand.critical => (
        foreground: danger,
        background: dangerBackground,
        border: danger.withValues(alpha: 0.35),
      ),
      MasteryBand.developing => (
        foreground: warning,
        background: warningBackground,
        border: warning.withValues(alpha: 0.35),
      ),
      MasteryBand.proficient => (
        foreground: info,
        background: infoBackground,
        border: info.withValues(alpha: 0.35),
      ),
      MasteryBand.mastered => (
        foreground: success,
        background: successBackground,
        border: success.withValues(alpha: 0.35),
      ),
    };
  }

  @override
  LearnPulseColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceSubtle,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? brand,
    Color? brandSubtle,
    Color? accent,
    Color? success,
    Color? successBackground,
    Color? warning,
    Color? warningBackground,
    Color? danger,
    Color? dangerBackground,
    Color? info,
    Color? infoBackground,
  }) {
    return LearnPulseColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      brand: brand ?? this.brand,
      brandSubtle: brandSubtle ?? this.brandSubtle,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      successBackground: successBackground ?? this.successBackground,
      warning: warning ?? this.warning,
      warningBackground: warningBackground ?? this.warningBackground,
      danger: danger ?? this.danger,
      dangerBackground: dangerBackground ?? this.dangerBackground,
      info: info ?? this.info,
      infoBackground: infoBackground ?? this.infoBackground,
    );
  }

  @override
  LearnPulseColors lerp(ThemeExtension<LearnPulseColors>? other, double t) {
    if (other is! LearnPulseColors) return this;
    return LearnPulseColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandSubtle: Color.lerp(brandSubtle, other.brandSubtle, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      successBackground: Color.lerp(
        successBackground,
        other.successBackground,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningBackground: Color.lerp(
        warningBackground,
        other.warningBackground,
        t,
      )!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerBackground: Color.lerp(
        dangerBackground,
        other.dangerBackground,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      infoBackground: Color.lerp(infoBackground, other.infoBackground, t)!,
    );
  }
}

extension LearnPulseThemeContext on BuildContext {
  LearnPulseColors get lpColors =>
      Theme.of(this).extension<LearnPulseColors>() ?? LearnPulseColors.light;

  TextTheme get textStyles => Theme.of(this).textTheme;
}
