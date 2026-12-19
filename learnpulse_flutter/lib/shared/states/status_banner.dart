// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

enum BannerTone {
  info,
  success,
  warning,
  danger,
}

/// Inline status banner for contextual notices, validation alerts, and backend
/// integration status disclosures.
class StatusBanner extends StatelessWidget {
  const StatusBanner({
    super.key,
    required this.message,
    this.title,
    this.tone = BannerTone.info,
    this.action,
  });

  final String? title;
  final String message;
  final BannerTone tone;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final style = switch (tone) {
      BannerTone.info => (
        fg: colors.info,
        bg: colors.infoBackground,
        icon: Icons.info_outline,
      ),
      BannerTone.success => (
        fg: colors.success,
        bg: colors.successBackground,
        icon: Icons.check_circle_outline,
      ),
      BannerTone.warning => (
        fg: colors.warning,
        bg: colors.warningBackground,
        icon: Icons.warning_amber_outlined,
      ),
      BannerTone.danger => (
        fg: colors.danger,
        bg: colors.dangerBackground,
        icon: Icons.error_outline,
      ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: style.fg.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(style.icon, color: style.fg, size: 18),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: context.textStyles.labelLarge?.copyWith(
                      color: style.fg,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                ],
                Text(
                  message,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: style.fg,
                  ),
                ),
              ],
            ),
          ),
          if (action != null) ...[
            const SizedBox(width: AppSpacing.sm),
            action!,
          ],
        ],
      ),
    );
  }
}
