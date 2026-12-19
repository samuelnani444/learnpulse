// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/routing/app_route.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/recovery_models.dart';
import '../controllers/student_recovery_controller.dart';

/// Filterable daily study task list with completion toggles, scheduled day
/// allocation tags, and direct shortcuts to Materials and Assessments.
class DailyStudyPlanSection extends StatelessWidget {
  const DailyStudyPlanSection({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  final StudentRecoveryController controller;
  final ValueChanged<AppRoute> onNavigate;

  Future<void> _showTaskDetail(
    BuildContext context,
    RecoveryTaskItem task,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(task.title),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 500,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${task.courseCode} • ${task.conceptTitle} • '
                  '${task.estimatedMinutes} min • ${task.dayBucketLabel}',
                  style: dialogContext.textStyles.titleSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  task.rationale,
                  style: dialogContext.textStyles.bodyMedium,
                ),
                if (task.materialTitle != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Linked Material Citation (Milestone 5)',
                    style: dialogContext.textStyles.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${task.materialTitle}'
                    '${task.materialPageRange != null ? ' (${task.materialPageRange})' : ''}',
                    style: dialogContext.textStyles.bodyMedium,
                  ),
                ],
                if (task.linkedAssessmentTitle != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Related Assessment (Milestone 6)',
                    style: dialogContext.textStyles.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.linkedAssessmentTitle!,
                    style: dialogContext.textStyles.bodyMedium,
                  ),
                ],
                if (task.teacherNote != null &&
                    task.teacherNote!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Instructor Note',
                    style: dialogContext.textStyles.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.teacherNote!,
                    style: dialogContext.textStyles.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          if (task.materialTitle != null)
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                onNavigate(AppRoute.studentMaterials);
              },
              icon: const Icon(Icons.menu_book_outlined, size: 16),
              label: const Text('Open Materials'),
            ),
          if (task.linkedAssessmentId != null)
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                onNavigate(AppRoute.studentAssessments);
              },
              icon: const Icon(Icons.quiz_outlined, size: 16),
              label: const Text('Open Assessments'),
            ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final plan = controller.plan;
    if (plan == null) return const SizedBox.shrink();

    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);
    final hasFilters =
        controller.courseFilterId != null ||
        controller.taskStatusFilter != null;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Personalized Recovery Study Plan',
                      style: context.textStyles.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Prioritized daily tasks linking source PDFs and verification checks',
                      style: context.textStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              if (hasFilters)
                TextButton.icon(
                  onPressed: controller.resetFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                  label: const Text('Reset Filters'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 250,
                child: DropdownButtonFormField<String?>(
                  key: ValueKey('rec-course-${controller.courseFilterId}'),
                  initialValue: controller.courseFilterId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Course'),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Courses'),
                    ),
                    for (final course in plan.courses)
                      DropdownMenuItem<String?>(
                        value: course.courseId,
                        child: Text(
                          '${course.code} — ${course.title}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: controller.setCourseFilter,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: controller.taskStatusFilter == null,
                onSelected: (_) => controller.setStatusFilter(null),
              ),
              for (final status in RecoveryTaskStatus.values)
                ChoiceChip(
                  label: Text(status.label),
                  selected: controller.taskStatusFilter == status,
                  onSelected: (_) => controller.setStatusFilter(status),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (plan.tasks.isEmpty)
            EmptyStateView(
              icon: Icons.task_alt_outlined,
              title: 'No matching recovery tasks',
              message: hasFilters
                  ? 'No tasks match the current course or status filter.'
                  : 'All active recovery tasks are complete.',
              actionLabel: hasFilters ? 'Reset Filters' : null,
              onAction: hasFilters ? controller.resetFilters : null,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: plan.tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final task = plan.tasks[index];
                return _RecoveryTaskCard(
                  task: task,
                  colors: colors,
                  isUpdating: controller.isUpdating,
                  onUpdateStatus: (next) =>
                      controller.updateTaskStatus(task, next),
                  onOpenDetails: () => _showTaskDetail(context, task),
                  onOpenMaterials: task.materialTitle == null
                      ? null
                      : () => onNavigate(AppRoute.studentMaterials),
                  onOpenAssessments: task.linkedAssessmentId == null
                      ? null
                      : () => onNavigate(AppRoute.studentAssessments),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _RecoveryTaskCard extends StatelessWidget {
  const _RecoveryTaskCard({
    required this.task,
    required this.colors,
    required this.isUpdating,
    required this.onUpdateStatus,
    required this.onOpenDetails,
    this.onOpenMaterials,
    this.onOpenAssessments,
  });

  final RecoveryTaskItem task;
  final LearnPulseColors colors;
  final bool isUpdating;
  final ValueChanged<RecoveryTaskStatus> onUpdateStatus;
  final VoidCallback onOpenDetails;
  final VoidCallback? onOpenMaterials;
  final VoidCallback? onOpenAssessments;

  @override
  Widget build(BuildContext context) {
    final priorityStyle = switch (task.priority) {
      RecoveryPriority.critical => (
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
      RecoveryPriority.high => (
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      RecoveryPriority.medium => (
        fg: colors.info,
        bg: colors.infoBackground,
      ),
      RecoveryPriority.routine => (
        fg: colors.textSecondary,
        bg: colors.surface,
      ),
    };

    final statusStyle = switch (task.status) {
      RecoveryTaskStatus.completed => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      RecoveryTaskStatus.inProgress => (
        fg: colors.brand,
        bg: colors.brandSubtle,
      ),
      RecoveryTaskStatus.skipped => (
        fg: colors.textMuted,
        bg: colors.surface,
      ),
      RecoveryTaskStatus.pending => (
        fg: colors.textSecondary,
        bg: colors.surface,
      ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: task.isTeacherPinned
              ? colors.brand.withValues(alpha: 0.5)
              : colors.border,
          width: task.isTeacherPinned ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _Badge(
                label: task.dayBucketLabel,
                fg: colors.brand,
                bg: colors.brandSubtle,
              ),
              _Badge(
                label: '${task.priority.label} Priority',
                fg: priorityStyle.fg,
                bg: priorityStyle.bg,
              ),
              _Badge(
                label: task.status.label,
                fg: statusStyle.fg,
                bg: statusStyle.bg,
              ),
              if (task.isTeacherPinned)
                _Badge(
                  label: 'Pinned by Teacher',
                  fg: colors.info,
                  bg: colors.infoBackground,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            task.title,
            style: context.textStyles.titleSmall?.copyWith(
              decoration: task.status == RecoveryTaskStatus.completed
                  ? TextDecoration.lineThrough
                  : null,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${task.courseCode} • ${task.conceptTitle} • ~${task.estimatedMinutes} min • ${task.kind.label}',
            style: context.textStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(task.rationale, style: context.textStyles.bodyMedium),
          if (task.materialTitle != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Source: ${task.materialTitle}'
              '${task.materialPageRange != null ? ' (${task.materialPageRange})' : ''}',
              style: context.textStyles.labelSmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              if (task.status == RecoveryTaskStatus.pending)
                OutlinedButton.icon(
                  onPressed: isUpdating
                      ? null
                      : () => onUpdateStatus(RecoveryTaskStatus.inProgress),
                  icon: const Icon(Icons.play_arrow_outlined, size: 16),
                  label: const Text('Start'),
                ),
              if (task.status != RecoveryTaskStatus.completed)
                FilledButton.tonalIcon(
                  onPressed: isUpdating
                      ? null
                      : () => onUpdateStatus(RecoveryTaskStatus.completed),
                  icon: const Icon(Icons.check_circle_outline, size: 16),
                  label: const Text('Mark Complete'),
                )
              else
                OutlinedButton.icon(
                  onPressed: isUpdating
                      ? null
                      : () => onUpdateStatus(RecoveryTaskStatus.pending),
                  icon: const Icon(Icons.undo, size: 16),
                  label: const Text('Reopen'),
                ),
              if (task.status != RecoveryTaskStatus.skipped &&
                  task.status != RecoveryTaskStatus.completed)
                TextButton(
                  onPressed: isUpdating
                      ? null
                      : () => onUpdateStatus(RecoveryTaskStatus.skipped),
                  child: const Text('Skip'),
                ),
              TextButton.icon(
                onPressed: onOpenDetails,
                icon: const Icon(Icons.info_outline, size: 16),
                label: const Text('Details'),
              ),
              if (onOpenMaterials != null)
                TextButton.icon(
                  onPressed: onOpenMaterials,
                  icon: const Icon(Icons.menu_book_outlined, size: 16),
                  label: const Text('Materials'),
                ),
              if (onOpenAssessments != null)
                TextButton.icon(
                  onPressed: onOpenAssessments,
                  icon: const Icon(Icons.quiz_outlined, size: 16),
                  label: const Text('Quiz'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.fg,
    required this.bg,
  });

  final String label;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: context.textStyles.labelSmall?.copyWith(color: fg),
      ),
    );
  }
}
