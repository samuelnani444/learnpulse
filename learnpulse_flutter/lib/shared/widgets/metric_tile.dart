// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'app_card.dart';

enum MetricTrend {
  up,
  neutral,
  down,
}

/// Clean SaaS KPI card displaying a metric value, label, optional icon, and trend.
class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.icon,
    this.trendLabel,
    this.trend = MetricTrend.neutral,
  });

  final String label;
  final String value;
  final String? caption;
  final IconData? icon;
  final String? trendLabel;
  final MetricTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final trendColors = switch (trend) {
      MetricTrend.up => (
        fg: colors.success,
        bg: colors.successBackground,
        icon: Icons.north_east,
      ),
      MetricTrend.neutral => (
        fg: colors.textSecondary,
        bg: colors.surfaceSubtle,
        icon: Icons.horizontal_rule,
      ),
      MetricTrend.down => (
        fg: colors.danger,
        bg: colors.dangerBackground,
        icon: Icons.south_east,
      ),
    };

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: context.textStyles.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null) Icon(icon, size: 18, color: colors.textMuted),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: AppTypography.monoMetric(colors, fontSize: 26),
          ),
          if (trendLabel != null || caption != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (trendLabel != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: trendColors.bg,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          trendColors.icon,
                          size: 12,
                          color: trendColors.fg,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          trendLabel!,
                          style: context.textStyles.labelSmall?.copyWith(
                            color: trendColors.fg,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (caption != null)
                  Text(caption!, style: context.textStyles.bodySmall),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
