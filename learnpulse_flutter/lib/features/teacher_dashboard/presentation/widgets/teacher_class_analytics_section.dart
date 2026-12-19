// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/cohort_analytics.dart';

/// Displays concept-level bottlenecks, recovery/improvement summaries, and recent course activity.
class TeacherClassAnalyticsSection extends StatelessWidget {
  const TeacherClassAnalyticsSection({
    super.key,
    required this.bottlenecks,
    required this.onOpenMaterials,
    required this.onOpenDetailedAnalytics,
    this.improvementAnalytics,
    this.recoveryAnalytics,
    this.assessmentAnalytics,
    this.recentActivities,
    this.hasMoreActivities = false,
    this.isLoadingMoreActivities = false,
    this.activitiesError,
    this.onLoadMoreActivities,
  });

  final List<ConceptBottleneckItem> bottlenecks;
  final VoidCallback onOpenMaterials;
  final VoidCallback onOpenDetailedAnalytics;
  final TeacherImprovementAnalytics? improvementAnalytics;
  final TeacherRecoveryAnalytics? recoveryAnalytics;
  final TeacherAssessmentAnalytics? assessmentAnalytics;
  final PaginatedCourseActivities? recentActivities;
  final bool hasMoreActivities;
  final bool isLoadingMoreActivities;
  final String? activitiesError;
  final VoidCallback? onLoadMoreActivities;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final activities = recentActivities?.items ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          title: 'Class Analytics · Concept Bottlenecks',
          subtitle:
              'Topics with the highest share of students below proficient',
          trailing: TextButton(
            onPressed: onOpenDetailedAnalytics,
            child: const Text('Full analytics'),
          ),
          child: bottlenecks.isEmpty
              ? const EmptyStateView(
                  icon: Icons.analytics_outlined,
                  title: 'No concept bottlenecks detected',
                  message:
                      'Cohort concept mastery data will populate once assessments are graded.',
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < bottlenecks.length; i++) ...[
                      if (i > 0) Divider(color: colors.border),
                      _BottleneckRow(item: bottlenecks[i]),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        onPressed: onOpenMaterials,
                        icon: const Icon(Icons.upload_file_outlined, size: 17),
                        label: const Text('Manage Course Materials'),
                      ),
                    ),
                  ],
                ),
        ),
        if (recoveryAnalytics != null ||
            improvementAnalytics != null ||
            assessmentAnalytics != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppCard(
            title: 'Course Recovery & Reassessment Pulse',
            subtitle:
                'Recovery plans, reassessment outcomes, and assessment mix',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (recoveryAnalytics != null)
                  _PulseStatRow(
                    label: 'Recovery Plans',
                    value:
                        '${recoveryAnalytics!.studentsWithActivePlanCount} students · '
                        '${recoveryAnalytics!.totalCompletedActivities}/${recoveryAnalytics!.totalActivities} tasks',
                  ),
                if (improvementAnalytics != null)
                  _PulseStatRow(
                    label: 'Reassessment Improvement',
                    value:
                        '${improvementAnalytics!.improvedCount} improved · '
                        '${improvementAnalytics!.declinedCount} declined · '
                        '${improvementAnalytics!.averageImprovementDelta != null ? '${improvementAnalytics!.averageImprovementDelta!.toStringAsFixed(1)}% delta' : 'No delta yet'}',
                  ),
                if (assessmentAnalytics != null)
                  _PulseStatRow(
                    label: 'Assessments',
                    value:
                        '${assessmentAnalytics!.publishedAssessments} published · '
                        '${assessmentAnalytics!.draftAssessments} draft · '
                        '${assessmentAnalytics!.totalSubmittedAttempts} '
                        '${assessmentAnalytics!.areSubmittedAttemptsProvisional ? 'submissions (provisional)' : 'submissions'}',
                  ),
              ],
            ),
          ),
        ],
        if (recentActivities != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppCard(
            title: recentActivities!.isProvisional
                ? 'Recent Course Activity (Provisional)'
                : 'Recent Course Activity',
            subtitle: recentActivities!.isProvisional
                ? 'Provisional cohort activity feed — streamed directly from backend without filtering'
                : 'Latest cohort assessments, recovery steps, and mastery updates',
            child: activities.isEmpty
                ? const EmptyStateView(
                    icon: Icons.history_outlined,
                    title: 'No course activity yet',
                    message:
                        'Course assessment and recovery activity will appear here.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < activities.length; i++) ...[
                        if (i > 0) Divider(color: colors.border),
                        _CourseActivityRow(item: activities[i]),
                      ],
                      if (activitiesError != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          activitiesError!,
                          style: context.textStyles.bodySmall?.copyWith(
                            color: colors.danger,
                          ),
                        ),
                      ],
                      if (hasMoreActivities &&
                          onLoadMoreActivities != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            key: const ValueKey(
                              'teacher_load_more_course_activities_button',
                            ),
                            onPressed: isLoadingMoreActivities
                                ? null
                                : onLoadMoreActivities,
                            icon: isLoadingMoreActivities
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.expand_more, size: 18),
                            label: Text(
                              isLoadingMoreActivities
                                  ? 'Loading earlier activity...'
                                  : 'Load earlier activity',
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ],
    );
  }
}

class _PulseStatRow extends StatelessWidget {
  const _PulseStatRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(label, style: context.textStyles.labelMedium),
          ),
          Expanded(
            child: Text(value, style: context.textStyles.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _CourseActivityRow extends StatelessWidget {
  const _CourseActivityRow({required this.item});

  final TeacherCourseActivity item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${item.typeLabel} · ${item.title}',
            style: context.textStyles.titleSmall,
          ),
          const SizedBox(height: 2),
          Text(
            '${item.courseCode} · ${item.outcomeSummary}',
            style: context.textStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _BottleneckRow extends StatelessWidget {
  const _BottleneckRow({required this.item});

  final ConceptBottleneckItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isUnassessed =
        !item.isAssessed || item.band == MasteryBand.unassessed;
    final style = colors.masteryStyle(item.band);
    final progress = isUnassessed
        ? 0.0
        : (item.averageMasteryPercent / 100).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: context.textStyles.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      isUnassessed
                          ? '${item.courseCode} · ${item.unassessedStudentCount} unassessed'
                          : '${item.courseCode} · ${item.studentsBelowProficient}/${item.totalAssessedStudents} students below proficient',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              MasteryBandBadge(
                band: item.band,
                scorePercentage: isUnassessed
                    ? null
                    : item.averageMasteryPercent,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: colors.surfaceSubtle,
              color: style.foreground,
            ),
          ),
        ],
      ),
    );
  }
}
