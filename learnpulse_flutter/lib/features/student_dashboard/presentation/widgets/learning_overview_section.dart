// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../../../shared/widgets/progress_charts.dart';
import '../../domain/models/mastery_overview.dart';

/// Displays aggregated student KPIs, mastery band distribution, and trend chart.
class LearningOverviewSection extends StatelessWidget {
  const LearningOverviewSection({
    super.key,
    required this.overview,
    required this.trends,
  });

  final LearningOverviewMetrics overview;
  final List<ProgressTrendPoint> trends;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Breakpoints.isDesktop(context);
    final isUnassessed = overview.overallBand == MasteryBand.unassessed;
    final deltaSign = overview.masteryDeltaPercent >= 0 ? '+' : '';
    final deltaTrend = overview.masteryDeltaPercent > 0
        ? MetricTrend.up
        : overview.masteryDeltaPercent < 0
        ? MetricTrend.down
        : MetricTrend.neutral;

    final kpiGrid = ResponsiveGrid(
      desktopColumns: 3,
      tabletColumns: 3,
      mobileColumns: 1,
      children: [
        MetricTile(
          label: 'Enrolled Courses',
          value: '${overview.enrolledCoursesCount}',
          caption: '${overview.totalTrackedConcepts} concepts tracked',
          icon: Icons.menu_book_outlined,
        ),
        MetricTile(
          label: 'Overall Learning Progress',
          value: '${overview.overallProgressPercent.round()}%',
          caption: 'Across active modules',
          icon: Icons.track_changes_outlined,
          trendLabel: overview.enrolledCoursesCount == 0
              ? 'Not started'
              : 'On track',
          trend: overview.enrolledCoursesCount == 0
              ? MetricTrend.neutral
              : MetricTrend.up,
        ),
        MetricTile(
          label: 'Average Mastery',
          value: isUnassessed
              ? '--'
              : '${overview.averageMasteryPercent.round()}%',
          caption: isUnassessed ? 'Not yet assessed' : '14-day trend',
          icon: Icons.auto_graph_outlined,
          trendLabel: isUnassessed
              ? 'Unassessed'
              : '$deltaSign${overview.masteryDeltaPercent.toStringAsFixed(1)}%',
          trend: isUnassessed ? MetricTrend.neutral : deltaTrend,
        ),
      ],
    );

    final trendCard = AppCard(
      title: 'Mastery & Progress Trend',
      subtitle: 'Weekly longitudinal mastery across enrolled courses',
      trailing: MasteryBandBadge(
        band: overview.overallBand,
        scorePercentage: isUnassessed ? null : overview.averageMasteryPercent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MasteryTrendChart(
            points: [
              for (final point in trends)
                TrendChartPoint(
                  label: point.label,
                  valuePercent: point.masteryPercent,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Concept Mastery Distribution',
            style: context.textStyles.titleSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          MasteryDistributionBar(distribution: overview.bandDistribution),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        kpiGrid,
        SizedBox(height: isDesktop ? AppSpacing.lg : AppSpacing.md),
        trendCard,
      ],
    );
  }
}
