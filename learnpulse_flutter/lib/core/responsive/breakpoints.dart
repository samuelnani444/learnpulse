import 'package:flutter/widgets.dart';

/// Viewport classes for responsive Flutter Web and desktop/mobile layouts.
enum ViewportSize {
  mobile,
  tablet,
  desktop,
}

/// Breakpoint definitions for LearnPulse responsive layouts.
abstract final class Breakpoints {
  static const double tabletMin = 768;
  static const double desktopMin = 1200;

  static ViewportSize fromWidth(double width) {
    if (width >= desktopMin) return ViewportSize.desktop;
    if (width >= tabletMin) return ViewportSize.tablet;
    return ViewportSize.mobile;
  }

  static ViewportSize of(BuildContext context) {
    return fromWidth(MediaQuery.sizeOf(context).width);
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ViewportSize.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ViewportSize.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == ViewportSize.desktop;
}
