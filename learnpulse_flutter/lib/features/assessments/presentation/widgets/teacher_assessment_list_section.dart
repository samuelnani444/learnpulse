// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/assessment_models.dart';
import '../controllers/teacher_assessments_controller.dart';

/// Filterable teacher assessment catalog with Edit, Preview, Publish/Unpublish,
/// and Delete confirmation actions.
class TeacherAssessmentListSection extends StatefulWidget {
  const TeacherAssessmentListSection({
    super.key,
    required this.controller,
    required this.onPreview,
  });

  final TeacherAssessmentsController controller;
  final ValueChanged<AssessmentDefinition> onPreview;

  @override
  State<TeacherAssessmentListSection> createState() =>
      _TeacherAssessmentListSectionState();
}

class _TeacherAssessmentListSectionState
    extends State<TeacherAssessmentListSection> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
  }

  @override
  void didUpdateWidget(covariant TeacherAssessmentListSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller.searchQuery.isEmpty &&
        _searchController.text.isNotEmpty) {
      _searchController.clear();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(AssessmentDefinition assessment) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Assessment?'),
        content: Text(
          'Delete "${assessment.title}" (${assessment.courseCode})? '
          'In development mode this updates local fixture state only.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.controller.deleteAssessment(assessment);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);
    final hasFilters =
        controller.courseFilterId != null ||
        controller.statusFilter != null ||
        controller.searchQuery.trim().isNotEmpty;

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
                      'Course Assessments',
                      style: context.textStyles.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Search, filter by course or lifecycle status, preview questions, and manage publishing',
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
                width: isMobile ? double.infinity : 320,
                child: TextField(
                  controller: _searchController,
                  onChanged: controller.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search assessments by title or course...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: controller.searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              controller.setSearchQuery('');
                            },
                          )
                        : null,
                  ),
                ),
              ),
              SizedBox(
                width: isMobile ? double.infinity : 230,
                child: DropdownButtonFormField<String?>(
                  key: ValueKey('asm-course-${controller.courseFilterId}'),
                  initialValue: controller.courseFilterId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Course'),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Courses'),
                    ),
                    for (final course in controller.courses)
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
              SizedBox(
                width: isMobile ? double.infinity : 190,
                child: DropdownButtonFormField<AssessmentStatus?>(
                  key: ValueKey('asm-status-${controller.statusFilter?.name}'),
                  initialValue: controller.statusFilter,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: [
                    const DropdownMenuItem<AssessmentStatus?>(
                      value: null,
                      child: Text('All Statuses'),
                    ),
                    for (final status in AssessmentStatus.values)
                      DropdownMenuItem<AssessmentStatus?>(
                        value: status,
                        child: Text(status.label),
                      ),
                  ],
                  onChanged: controller.setStatusFilter,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (controller.assessments.isEmpty)
            EmptyStateView(
              icon: Icons.assignment_late_outlined,
              title: 'No matching assessments',
              message: hasFilters
                  ? 'No assessments match the active search or filter settings.'
                  : 'Create your first quiz or diagnostic assessment above.',
              actionLabel: hasFilters ? 'Reset Filters' : null,
              onAction: hasFilters ? controller.resetFilters : null,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.assessments.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final item = controller.assessments[index];
                return _TeacherAssessmentCard(
                  assessment: item,
                  colors: colors,
                  isBusy: controller.isSaving || controller.isDeleting,
                  onEdit: () => controller.beginEditAssessment(item),
                  onPreview: () => widget.onPreview(item),
                  onTogglePublish: () => controller.togglePublishState(item),
                  onDelete: () => _confirmDelete(item),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _TeacherAssessmentCard extends StatelessWidget {
  const _TeacherAssessmentCard({
    required this.assessment,
    required this.colors,
    required this.isBusy,
    required this.onEdit,
    required this.onPreview,
    required this.onTogglePublish,
    required this.onDelete,
  });

  final AssessmentDefinition assessment;
  final LearnPulseColors colors;
  final bool isBusy;
  final VoidCallback onEdit;
  final VoidCallback onPreview;
  final VoidCallback onTogglePublish;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final statusStyle = switch (assessment.status) {
      AssessmentStatus.published => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      AssessmentStatus.draft => (
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      AssessmentStatus.completed => (
        fg: colors.info,
        bg: colors.infoBackground,
      ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: colors.border),
      ),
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
                    Text(
                      assessment.title,
                      style: context.textStyles.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${assessment.courseCode} • ${assessment.courseTitle} • ${assessment.subject}',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs + 2,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: statusStyle.bg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: statusStyle.fg.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  assessment.status.label,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: statusStyle.fg,
                  ),
                ),
              ),
            ],
          ),
          if (assessment.description.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              assessment.description,
              style: context.textStyles.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              _Pill(
                label: '${assessment.questions.length} questions',
                colors: colors,
              ),
              _Pill(
                label: '${assessment.durationMinutes} min',
                colors: colors,
              ),
              _Pill(
                label: '${assessment.totalMarks} marks',
                colors: colors,
              ),
              _Pill(
                label: 'Due ${_formatDate(assessment.dueDate)}',
                colors: colors,
              ),
              _Pill(
                label: '${assessment.submissionCount} simulated submissions',
                colors: colors,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              OutlinedButton.icon(
                onPressed: isBusy ? null : onEdit,
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit'),
              ),
              OutlinedButton.icon(
                onPressed: onPreview,
                icon: const Icon(Icons.visibility_outlined, size: 16),
                label: const Text('Preview'),
              ),
              if (assessment.status != AssessmentStatus.completed)
                FilledButton.tonalIcon(
                  onPressed: isBusy ? null : onTogglePublish,
                  icon: Icon(
                    assessment.status == AssessmentStatus.draft
                        ? Icons.publish_outlined
                        : Icons.unpublished_outlined,
                    size: 16,
                  ),
                  label: Text(
                    assessment.status == AssessmentStatus.draft
                        ? 'Publish'
                        : 'Unpublish',
                  ),
                ),
              TextButton.icon(
                onPressed: isBusy ? null : onDelete,
                icon: Icon(
                  Icons.delete_outline,
                  size: 16,
                  color: colors.danger,
                ),
                label: Text(
                  'Delete',
                  style: TextStyle(color: colors.danger),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = date.toLocal();
    return '${months[local.month - 1]} ${local.day}, ${local.year}';
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.colors});

  final String label;
  final LearnPulseColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: colors.border),
      ),
      child: Text(label, style: context.textStyles.labelSmall),
    );
  }
}
