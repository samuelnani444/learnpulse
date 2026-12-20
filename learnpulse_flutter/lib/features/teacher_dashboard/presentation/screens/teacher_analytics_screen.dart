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
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_student_record.dart';
import '../controllers/teacher_dashboard_controller.dart';

/// Teacher Class Analytics screen surfacing early-warning struggling students,
/// cohort concept bottlenecks, and direct recovery intervention actions.
class TeacherAnalyticsScreen extends StatefulWidget {
  const TeacherAnalyticsScreen({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  final TeacherDashboardController controller;
  final ValueChanged<AppRoute> onNavigate;

  @override
  State<TeacherAnalyticsScreen> createState() => _TeacherAnalyticsScreenState();
}

class _TeacherAnalyticsScreenState extends State<TeacherAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.controller.status == TeacherDashboardStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant TeacherAnalyticsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller &&
        widget.controller.status == TeacherDashboardStatus.initial) {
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
          TeacherDashboardStatus.initial ||
          TeacherDashboardStatus.loading => const LoadingStateView(
            message: 'Loading class mastery analytics and risk signals...',
          ),
          TeacherDashboardStatus.error => ErrorStateView(
            title: 'Could not load class analytics',
            message:
                controller.errorMessage ??
                'Unable to retrieve cohort analytics right now.',
            onRetry: controller.load,
          ),
          TeacherDashboardStatus.empty => EmptyStateView(
            icon: Icons.analytics_outlined,
            title: 'No cohort analytics yet',
            message:
                'Once students complete assessments in your courses, LearnPulse will automatically surface struggling learners and concept bottlenecks here.',
            actionLabel: 'Manage Assessments',
            onAction: () => widget.onNavigate(AppRoute.teacherAssessments),
          ),
          TeacherDashboardStatus.loaded => _buildLoaded(context, controller),
        };
      },
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    TeacherDashboardController controller,
  ) {
    final data = controller.data!;
    final analytics = data.analytics;
    final metrics = analytics.metrics;

    final atRiskStudents = data.students.where((s) => s.needsAttention).toList()
      ..sort(
        (a, b) => a.overallMasteryPercent.compareTo(b.overallMasteryPercent),
      );
    final bottlenecks = [...analytics.conceptBottlenecks]
      ..sort(
        (a, b) => a.averageMasteryPercent.compareTo(b.averageMasteryPercent),
      );

    final trendPoints = analytics.trends
        .map(
          (t) => TrendChartPoint(
            label: t.label,
            valuePercent: t.averageMasteryPercent,
          ),
        )
        .toList();

    final deltaRounded = metrics.cohortMasteryDeltaPercent.round();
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
              title: 'Class Analytics & Early Warnings',
              subtitle:
                  'Identify struggling students early, pinpoint cohort concept bottlenecks, and launch targeted recovery interventions.',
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
                    key: const ValueKey('teacher_analytics_open_recovery'),
                    onPressed: () =>
                        widget.onNavigate(AppRoute.teacherRecovery),
                    icon: const Icon(Icons.healing_outlined, size: 18),
                    label: const Text('Recovery Interventions'),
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
                    'Displaying sample cohort analytics fixtures for preview. Connect to a live LearnPulse backend for real class records.',
              ),
            ],
            if (data.courses.length > 1) ...[
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  ChoiceChip(
                    label: const Text('All Courses'),
                    selected: controller.selectedCourseId == null,
                    onSelected: (_) => controller.selectCourse(null),
                  ),
                  for (final course in data.courses)
                    ChoiceChip(
                      label: Text(course.code),
                      selected: controller.selectedCourseId == course.courseId,
                      onSelected: (_) =>
                          controller.selectCourse(course.courseId),
                    ),
                ],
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
                        label: 'Students Flagged At-Risk',
                        value: '${metrics.studentsRequiringAttention}',
                        icon: Icons.warning_amber_rounded,
                        trend: metrics.studentsRequiringAttention > 0
                            ? MetricTrend.down
                            : MetricTrend.up,
                        caption: 'need early intervention',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Cohort Mastery',
                        value:
                            '${metrics.cohortAverageMasteryPercent.round()}%',
                        icon: Icons.analytics_outlined,
                        trendLabel: deltaLabel,
                        trend: deltaTrend,
                        caption: 'vs prior snapshot',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Assessment Completion',
                        value:
                            '${metrics.assessmentCompletionPercent.round()}%',
                        icon: Icons.assignment_turned_in_outlined,
                        caption:
                            'across ${metrics.totalStudentsCount} students',
                      ),
                    ),
                    SizedBox(
                      width: tileWidth,
                      child: MetricTile(
                        label: 'Concept Bottlenecks',
                        value: '${bottlenecks.length}',
                        icon: Icons.hub_outlined,
                        caption: 'across ${metrics.activeCoursesCount} courses',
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
                          'Cohort Mastery Trend',
                          style: context.textStyles.titleLarge,
                        ),
                      ),
                      MasteryBandBadge(
                        band: metrics.overallBand,
                        scorePercentage: metrics.cohortAverageMasteryPercent,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Track whether recovery interventions are lifting average mastery across the class.',
                    style: context.textStyles.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  MasteryTrendChart(points: trendPoints),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Student Mastery Distribution',
                    style: context.textStyles.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MasteryDistributionBar(
                    distribution: metrics.bandDistribution,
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
                    title: 'Early-Warning Watchlist',
                    subtitle:
                        'Students showing critical mastery or negative momentum so faculty can intervene before exams.',
                    trailing: TextButton.icon(
                      onPressed: () =>
                          widget.onNavigate(AppRoute.teacherRecovery),
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: const Text('Assign Tasks'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (atRiskStudents.isEmpty)
                    const StatusBanner(
                      tone: BannerTone.success,
                      title: 'No students currently flagged at-risk',
                      message:
                          'All tracked students in this view are holding steady or improving.',
                    )
                  else
                    for (var i = 0; i < atRiskStudents.length; i++) ...[
                      if (i > 0) const Divider(height: AppSpacing.lg),
                      _AtRiskStudentRow(
                        student: atRiskStudents[i],
                        onIntervene: () =>
                            widget.onNavigate(AppRoute.teacherRecovery),
                      ),
                    ],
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
                    title: 'Concept Bottlenecks',
                    subtitle:
                        'Topics where the highest share of learners scored below proficient mastery.',
                    trailing: Wrap(
                      spacing: AppSpacing.xs,
                      children: [
                        TextButton(
                          onPressed: () =>
                              widget.onNavigate(AppRoute.teacherMaterials),
                          child: const Text('Review Materials'),
                        ),
                        TextButton(
                          onPressed: () =>
                              widget.onNavigate(AppRoute.teacherAssessments),
                          child: const Text('Assessments'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (bottlenecks.isEmpty)
                    const StatusBanner(
                      tone: BannerTone.info,
                      title: 'No concept bottlenecks reported yet',
                      message:
                          'Bottlenecks appear once students submit assessments linked to approved concepts.',
                    )
                  else
                    for (var i = 0; i < bottlenecks.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.md),
                      _BottleneckCard(item: bottlenecks[i]),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AtRiskStudentRow extends StatelessWidget {
  const _AtRiskStudentRow({
    required this.student,
    required this.onIntervene,
  });

  final TeacherStudentSummary student;
  final VoidCallback onIntervene;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final delta = student.masteryDeltaPercent.round();
    final deltaText = delta >= 0 ? '+$delta%' : '$delta%';

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;
        final info = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(student.displayName, style: context.textStyles.titleSmall),
                MasteryBandBadge(
                  band: student.masteryBand,
                  scorePercentage: student.overallMasteryPercent,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              '${student.courseCode} · Trend $deltaText · ${student.activeRecoveryTasks} active recovery tasks',
              style: context.textStyles.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        );

        final action = OutlinedButton.icon(
          onPressed: onIntervene,
          icon: const Icon(Icons.healing_outlined, size: 16),
          label: const Text('Intervene'),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              info,
              const SizedBox(height: AppSpacing.sm),
              action,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: info),
            const SizedBox(width: AppSpacing.md),
            action,
          ],
        );
      },
    );
  }
}

class _BottleneckCard extends StatelessWidget {
  const _BottleneckCard({required this.item});

  final ConceptBottleneckItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final ratio = item.totalAssessedStudents == 0
        ? 0.0
        : (item.studentsBelowProficient / item.totalAssessedStudents) * 100;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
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
              Text(item.title, style: context.textStyles.titleSmall),
              MasteryBandBadge(
                band: item.band,
                scorePercentage: item.averageMasteryPercent,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${item.courseCode} · ${item.studentsBelowProficient}/${item.totalAssessedStudents} students below proficient (${ratio.round()}%)',
            style: context.textStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: (item.averageMasteryPercent / 100).clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: colors.border,
              valueColor: AlwaysStoppedAnimation<Color>(
                colors.masteryStyle(item.band).foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
