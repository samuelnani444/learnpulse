// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import 'breakpoints.dart';

/// Renders layout variants cleanly based on the active [ViewportSize].
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  @override
  Widget build(BuildContext context) {
    return switch (Breakpoints.of(context)) {
      ViewportSize.desktop => desktop,
      ViewportSize.tablet => tablet ?? desktop,
      ViewportSize.mobile => mobile,
    };
  }
}

/// Constrains page content width and applies consistent horizontal/vertical
/// padding appropriate for the current viewport size.
class PageContainer extends StatelessWidget {
  const PageContainer({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final padding = switch (Breakpoints.of(context)) {
      ViewportSize.desktop => AppSpacing.pagePaddingDesktop,
      ViewportSize.tablet => AppSpacing.pagePaddingTablet,
      ViewportSize.mobile => AppSpacing.pagePaddingMobile,
    };

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// Responsive grid helper that adapts column count across desktop, tablet,
/// and mobile viewports without overflowing.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.desktopColumns = 3,
    this.tabletColumns = 2,
    this.mobileColumns = 1,
    this.spacing = AppSpacing.md,
  });

  final List<Widget> children;
  final int desktopColumns;
  final int tabletColumns;
  final int mobileColumns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final columns = switch (Breakpoints.of(context)) {
      ViewportSize.desktop => desktopColumns,
      ViewportSize.tablet => tabletColumns,
      ViewportSize.mobile => mobileColumns,
    }.clamp(1, 6);

    if (children.isEmpty) return const SizedBox.shrink();

    final rows = <Widget>[];
    for (var start = 0; start < children.length; start += columns) {
      final end = (start + columns).clamp(0, children.length);
      final rowItems = children.sublist(start, end);
      final emptySlots = columns - rowItems.length;

      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < rowItems.length; i++) ...[
                if (i > 0) SizedBox(width: spacing),
                Expanded(child: rowItems[i]),
              ],
              for (var i = 0; i < emptySlots; i++) ...[
                SizedBox(width: spacing),
                const Expanded(child: SizedBox.shrink()),
              ],
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) SizedBox(height: spacing),
          rows[i],
        ],
      ],
    );
  }
}
