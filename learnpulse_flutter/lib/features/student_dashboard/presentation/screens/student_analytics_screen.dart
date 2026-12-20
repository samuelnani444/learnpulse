// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/routing/app_route.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../../../shared/widgets/progress_charts.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/mastery_overview.dart';
import '../controllers/student_dashboard_controller.dart';

/// Student Progress & Mastery analytics screen highlighting knowledge gaps and
/// AI-assisted recovery priorities using [StudentDashboardController].
class StudentAnalyticsScreen extends StatefulWidget {
  const StudentAnalyticsScreen({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  final StudentDashboardController controller;
  final ValueChanged<AppRoute> onNavigate;

  @override
  State<StudentAnalyticsScreen> createState() => _StudentAnalyticsScreenState();
}

class _StudentAnalyticsScreenState extends State<StudentAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.controller.status == StudentDashboardStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant StudentAnalyticsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == StudentDashboardStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return switch (controller.status) {
          StudentDashboardStatus.initial ||
          StudentDashboardStatus.loading => const LoadingStateView(
            message: 'Loading your mastery analytics and recovery signals...',
          ),
          StudentDashboardStatus.error => ErrorStateView(
            title: 'Could not load mastery analytics',
            message:
                controller.errorMessage ??
                'Unable to load your longitudinal progress data.',
            onRetry: controller.load,
          ),
          StudentDashboardStatus.empty => EmptyStateView(
            icon: Icons.insights_outlined,
            title: 'No mastery analytics yet',
            message:
                'Complete an assessment to build your concept mastery profile and unlock AI-assisted recovery recommendations.',
            actionLabel: 'Go to Assessments',
            onAction: () => widget.onNavigate(AppRoute.studentAssessments),
          ),
          StudentDashboardStatus.loaded => _buildLoaded(context, controller),
        };
      },
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    StudentDashboardController controller,
  ) {
    final data = controller.data!;
    final colors = context.lpColors;
    final overview = data.overview;
    final sortedWeakConcepts = [...data.weakConcepts]
      ..sort((a, b) => a.masteryPercent.compareTo(b.masteryPercent));

    final trendPoints = data.progressTrends
        .map(
          (p) => TrendChartPoint(
            label: p.label,
            valuePercent: p.masteryPercent,
          ),
        )
        .toList();

    final deltaRounded = overview.masteryDeltaPercent.round();
    final deltaLabel = deltaRounded >= 0 ? '+$deltaRounded%' : '$deltaRounded%';
    final deltaTrend = deltaRounded > 0
        ? MetricTrend.up
        : (deltaRounded < 0 ? MetricTrend.down : MetricTrend.neutral);

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: AppSpacing.xxl),
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              title: 'Progress & Mastery',
              subtitle:
                  'Track concept readiness over time and prioritize targeted recovery for weak foundations.',
              isPageTitle: true,
              trailing: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  OutlinedButton.icon(
                    onPressed: controller.isRefreshing
                        ? null
                        : () => controller.load(refresh: true),
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Refresh'),
                  ),
                  FilledButton.icon(
                    key: const ValueKey('student_analytics_open_recovery'),
                    onPressed: () =>
                        widget.onNavigate(AppRoute.studentRecovery),
                    icon: const Icon(Icons.route_outlined, size: 18),
                    label: const Text('Open Recovery Plan'),
                  ),
                ],
              ),
            ),
            if (data.isDevelopmentFixture) ...[
              const SizedBox(height: AppSpacing.md),
              StatusBanner(
                tone: BannerTone.info,
                title: 'Offline Demo Data',
                message:
                    data.dataSourceNotice ??
                    'Displaying sample mastery analytics fixtures for preview. Connect to a live LearnPulse backend for real learner records.',
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 960
                    ? 4
                    : (constraints.maxWidth >= 520 ? 2 : 1);
                final spacing = AppSpacing.md;
                final tileWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Average Mastery',
                        value: '${overview.averageMasteryPercent.round()}%',
                        icon: Icons.auto_graph_rounded,
                        trendLabel: deltaLabel,
                        trend: deltaTrend,
                        caption: 'vs prior period',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Weak Concepts Flagged',
                        value: '${sortedWeakConcepts.length}',
                        icon: Icons.priority_high_rounded,
                        trend: sortedWeakConcepts.isEmpty
                            ? MetricTrend.up
                            : MetricTrend.down,
                        caption: 'prioritized for recovery',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Tracked Concepts',
                        value: '${overview.totalTrackedConcepts}',
                        icon: Icons.hub_outlined,
                        caption:
                            'across ${overview.enrolledCoursesCount} courses',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Recovery Actions',
                        value: '${data.recommendations.length}',
                        icon: Icons.psychology_outlined,
                        caption: 'ready in your study plan',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Mastery Trend',
                          style: context.textStyles.titleLarge,
                        ),
                      ),
                      MasteryBandBadge(
                        band: overview.overallBand,
                        scorePercentage: overview.averageMasteryPercent,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Longitudinal readiness across your enrolled courses.',
                    style: context.textStyles.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  MasteryTrendChart(points: trendPoints),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Concept Band Distribution',
                    style: context.textStyles.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MasteryDistributionBar(
                    distribution: overview.bandDistribution,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    title: 'Priority Knowledge Gaps',
                    subtitle:
                        'Weak foundational concepts ranked for AI-assisted recovery so you close root gaps before advanced topics.',
                    trailing: TextButton.icon(
                      onPressed: () =>
                          widget.onNavigate(AppRoute.studentRecovery),
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: const Text('Start Recovery'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (sortedWeakConcepts.isEmpty)
                    const StatusBanner(
                      tone: BannerTone.success,
                      title: 'No critical gaps detected',
                      message:
                          'Keep taking scheduled assessments to maintain up-to-date mastery confidence.',
                    )
                  else
                    for (var i = 0; i < sortedWeakConcepts.length; i++) ...[
                      if (i > 0) const Divider(height: AppSpacing.lg),
                      _WeakConceptRow(
                        item: sortedWeakConcepts[i],
                        onPractice: () =>
                            widget.onNavigate(AppRoute.studentRecovery),
                      ),
                    ],
                ],
              ),
            ),
            if (data.enrolledCourses.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionHeader(
                      title: 'Course Mastery Breakdown',
                      subtitle:
                          'Compare concept completion and readiness across each enrolled course.',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (var i = 0; i < data.enrolledCourses.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.surfaceSubtle,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusMd,
                          ),
                          border: Border.all(color: colors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.xs,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  '${data.enrolledCourses[i].code} · ${data.enrolledCourses[i].title}',
                                  style: context.textStyles.titleSmall,
                                ),
                                MasteryBandBadge(
                                  band: data.enrolledCourses[i].masteryBand,
                                  scorePercentage: data
                                      .enrolledCourses[i]
                                      .averageMasteryPercent,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                              child: LinearProgressIndicator(
                                value:
                                    (data
                                                .enrolledCourses[i]
                                                .averageMasteryPercent /
                                            100)
                                        .clamp(0.0, 1.0),
                                minHeight: 8,
                                backgroundColor: colors.border,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  colors
                                      .masteryStyle(
                                        data.enrolledCourses[i].masteryBand,
                                      )
                                      .foreground,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${data.enrolledCourses[i].masteredConcepts}/${data.enrolledCourses[i].totalConcepts} concepts mastered',
                                    style: context.textStyles.bodySmall,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                TextButton(
                                  onPressed: () => widget.onNavigate(
                                    AppRoute.studentAssessments,
                                  ),
                                  child: const Text('Practice'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WeakConceptRow extends StatelessWidget {
  const _WeakConceptRow({
    required this.item,
    required this.onPractice,
  });

  final WeakConceptItem item;
  final VoidCallback onPractice;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;
        final details = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(item.title, style: context.textStyles.titleSmall),
                MasteryBandBadge(
                  band: item.band,
                  scorePercentage: item.masteryPercent,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              '${item.courseCode} · Confidence ${item.confidencePercent.round()}% · ${item.suggestedAction}',
              style: context.textStyles.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        );

        final button = OutlinedButton.icon(
          onPressed: onPractice,
          icon: const Icon(Icons.route_outlined, size: 16),
          label: const Text('Recover'),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              details,
              const SizedBox(height: AppSpacing.sm),
              button,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: details),
            const SizedBox(width: AppSpacing.md),
            button,
          ],
        );
      },
    );
  }
}
