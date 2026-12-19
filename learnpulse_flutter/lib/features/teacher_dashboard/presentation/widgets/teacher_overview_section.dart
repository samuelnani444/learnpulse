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
import '../../domain/models/cohort_analytics.dart';

/// Displays teacher KPI summary cards, cohort mastery trend, and distribution.
class TeacherOverviewSection extends StatelessWidget {
  const TeacherOverviewSection({
    super.key,
    required this.analytics,
  });

  final TeacherClassAnalyticsSummary analytics;

  @override
  Widget build(BuildContext context) {
    final metrics = analytics.metrics;
    final isDesktop = Breakpoints.isDesktop(context);
    final isUnassessed =
        !metrics.isMasteryAssessed ||
        metrics.overallBand == MasteryBand.unassessed;
    final hasDelta = metrics.hasImprovementDelta;
    final deltaSign = metrics.cohortMasteryDeltaPercent >= 0 ? '+' : '';
    final deltaTrend = !hasDelta
        ? MetricTrend.neutral
        : metrics.cohortMasteryDeltaPercent > 0
        ? MetricTrend.up
        : metrics.cohortMasteryDeltaPercent < 0
        ? MetricTrend.down
        : MetricTrend.neutral;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ResponsiveGrid(
          desktopColumns: 4,
          tabletColumns: 2,
          mobileColumns: 1,
          children: [
            MetricTile(
              label: 'Managed Courses',
              value: '${metrics.activeCoursesCount}',
              caption: metrics.publishedCoursesCount > 0
                  ? '${metrics.publishedCoursesCount} published'
                  : 'Active this term',
              icon: Icons.library_books_outlined,
            ),
            MetricTile(
              label: 'Enrolled Students',
              value: '${metrics.totalStudentsCount}',
              caption:
                  '${metrics.assessmentCompletionPercent.round()}% recovery completion',
              icon: Icons.groups_outlined,
              trendLabel: 'Cohort',
              trend: MetricTrend.neutral,
            ),
            MetricTile(
              label: 'Cohort Mastery',
              value: isUnassessed
                  ? '--'
                  : '${metrics.cohortAverageMasteryPercent.round()}%',
              caption: isUnassessed ? 'Not yet assessed' : 'Improvement delta',
              icon: Icons.auto_graph_outlined,
              trendLabel: !hasDelta
                  ? (isUnassessed ? 'Unassessed' : 'No delta yet')
                  : '$deltaSign${metrics.cohortMasteryDeltaPercent.toStringAsFixed(1)}%',
              trend: deltaTrend,
            ),
            MetricTile(
              label: 'Need Attention',
              value: '${metrics.studentsRequiringAttention}',
              caption: metrics.usesActiveGapsForAttention
                  ? 'Active knowledge gaps'
                  : 'Critical or declining',
              icon: Icons.notification_important_outlined,
              trendLabel: metrics.studentsRequiringAttention > 0
                  ? 'Review'
                  : 'Clear',
              trend: metrics.studentsRequiringAttention > 0
                  ? MetricTrend.down
                  : MetricTrend.up,
            ),
          ],
        ),
        SizedBox(height: isDesktop ? AppSpacing.lg : AppSpacing.md),
        AppCard(
          title: 'Cohort Mastery & Completion Trend',
          subtitle: 'Weekly aggregate performance across selected course scope',
          trailing: MasteryBandBadge(
            band: metrics.overallBand,
            scorePercentage: isUnassessed
                ? null
                : metrics.cohortAverageMasteryPercent,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MasteryTrendChart(
                points: [
                  for (final point in analytics.trends)
                    TrendChartPoint(
                      label: point.label,
                      valuePercent: point.averageMasteryPercent,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                metrics.isBandDistributionProvisional
                    ? 'Cohort Mastery Distribution · Provisional Snapshot'
                    : 'Cohort Mastery Distribution',
                style: context.textStyles.titleSmall,
              ),
              if (metrics.isBandDistributionProvisional) ...[
                const SizedBox(height: 4),
                Text(
                  'Provisional / unavailable for unique student counts — snapshot distribution only.',
                  key: const ValueKey(
                    'teacher_band_distribution_provisional_notice',
                  ),
                  style: context.textStyles.bodySmall,
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              MasteryDistributionBar(
                distribution: metrics.bandDistribution,
                countUnitLabel: metrics.isBandDistributionProvisional
                    ? 'snapshots'
                    : null,
                emptyMessage: metrics.isBandDistributionProvisional
                    ? 'Provisional mastery distribution unavailable (no snapshot entries).'
                    : 'No concepts assessed yet.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
