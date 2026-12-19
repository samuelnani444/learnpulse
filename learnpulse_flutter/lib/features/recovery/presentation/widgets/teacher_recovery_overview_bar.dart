// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../domain/models/recovery_models.dart';

/// Displays the four Teacher Recovery monitoring KPI cards.
class TeacherRecoveryOverviewBar extends StatelessWidget {
  const TeacherRecoveryOverviewBar({
    super.key,
    required this.metrics,
  });

  final TeacherRecoveryMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      desktopColumns: 4,
      tabletColumns: 2,
      mobileColumns: 1,
      spacing: AppSpacing.md,
      children: [
        MetricTile(
          label: 'Active Plans',
          value: '${metrics.activePlansCount}',
          icon: Icons.route_outlined,
          trend: MetricTrend.neutral,
          trendLabel: 'Enrolled learners',
          caption: 'Tracked recovery plans',
        ),
        MetricTile(
          label: 'Stalled Learners',
          value: '${metrics.stalledLearnersCount}',
          icon: Icons.hourglass_disabled_outlined,
          trend: metrics.stalledLearnersCount > 0
              ? MetricTrend.down
              : MetricTrend.up,
          trendLabel: 'Idle >= 24h',
          caption: 'Need outreach',
        ),
        MetricTile(
          label: 'Root Blockers',
          value: '${metrics.criticalBlockersCount}',
          icon: Icons.account_tree_outlined,
          trend: MetricTrend.neutral,
          trendLabel: 'Root gaps',
          caption: 'Blocking mastery',
        ),
        MetricTile(
          label: 'Avg Adherence',
          value: '${metrics.averageAdherencePercent.round()}%',
          icon: Icons.trending_up_outlined,
          trend: metrics.averageAdherencePercent >= 50
              ? MetricTrend.up
              : MetricTrend.neutral,
          trendLabel: 'Cohort completion',
          caption: 'Scheduled recovery tasks',
        ),
      ],
    );
  }
}
