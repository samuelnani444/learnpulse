import 'package:flutter/widgets.dart';

/// Consistent spacing, radius, and dimension tokens across LearnPulse.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusFull = 999;

  static const double sidebarWidth = 264;
  static const double navRailWidth = 80;
  static const double topBarHeight = 64;
  static const double maxContentWidth = 1360;

  static const EdgeInsets pagePaddingDesktop = EdgeInsets.symmetric(
    horizontal: xl,
    vertical: lg,
  );
  static const EdgeInsets pagePaddingTablet = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: lg,
  );
  static const EdgeInsets pagePaddingMobile = EdgeInsets.symmetric(
    horizontal: md,
    vertical: md,
  );
}
