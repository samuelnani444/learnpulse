// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/assessment_preview.dart';

/// Displays upcoming or in-progress assessments with due dates, statuses,
/// and an explicit empty state when none are scheduled.
class UpcomingAssessmentsSection extends StatelessWidget {
  const UpcomingAssessmentsSection({
    super.key,
    required this.assessments,
    required this.onViewAssessments,
  });

  final List<UpcomingAssessmentItem> assessments;
  final VoidCallback onViewAssessments;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Upcoming Assessments',
      subtitle: 'Scheduled quizzes, practice checks, and deadlines',
      trailing: TextButton(
        onPressed: onViewAssessments,
        child: const Text('All assessments'),
      ),
      child: assessments.isEmpty
          ? const EmptyStateView(
              icon: Icons.event_available_outlined,
              title: 'No upcoming assessments',
              message:
                  'You are caught up on scheduled quizzes across your courses.',
            )
          : Column(
              children: [
                for (var i = 0; i < assessments.length; i++) ...[
                  if (i > 0) Divider(color: context.lpColors.border),
                  _AssessmentRow(
                    item: assessments[i],
                    onTap: onViewAssessments,
                  ),
                ],
              ],
            ),
    );
  }
}

class _AssessmentRow extends StatelessWidget {
  const _AssessmentRow({
    required this.item,
    required this.onTap,
  });

  final UpcomingAssessmentItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final badge = _statusStyle(colors, item.status);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: badge.bg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(Icons.assignment_outlined, color: badge.fg, size: 19),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: context.textStyles.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: 2,
                    children: [
                      Text(
                        '${item.courseCode} · ${item.courseTitle}',
                        style: context.textStyles.bodySmall,
                      ),
                      Text(
                        '• ${item.questionCount} questions (~${item.estimatedMinutes} min)',
                        style: context.textStyles.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xxs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: badge.bg,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusFull,
                          ),
                        ),
                        child: Text(
                          badge.label,
                          style: context.textStyles.labelSmall?.copyWith(
                            color: badge.fg,
                          ),
                        ),
                      ),
                      Text(
                        _formatDueDate(item.dueAt),
                        style: context.textStyles.labelMedium?.copyWith(
                          color: item.status == AssessmentScheduleStatus.dueSoon
                              ? colors.warning
                              : colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  ({String label, Color fg, Color bg}) _statusStyle(
    LearnPulseColors colors,
    AssessmentScheduleStatus status,
  ) {
    return switch (status) {
      AssessmentScheduleStatus.dueSoon => (
        label: 'Due Soon',
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      AssessmentScheduleStatus.inProgress => (
        label: 'In Progress',
        fg: colors.info,
        bg: colors.infoBackground,
      ),
      AssessmentScheduleStatus.scheduled => (
        label: 'Scheduled',
        fg: colors.textSecondary,
        bg: colors.surfaceSubtle,
      ),
      AssessmentScheduleStatus.completed => (
        label: 'Completed',
        fg: colors.success,
        bg: colors.successBackground,
      ),
    };
  }

  String _formatDueDate(DateTime dueAt) {
    final diff = dueAt.difference(DateTime.now());
    if (diff.inHours <= 0) return 'Due today';
    if (diff.inHours < 24) return 'Due in ${diff.inHours}h';
    if (diff.inDays == 1) return 'Due tomorrow';
    return 'Due in ${diff.inDays} days';
  }
}
