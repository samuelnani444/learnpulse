// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/recovery_models.dart';
import '../controllers/teacher_recovery_controller.dart';

/// Displays an individual learner's prerequisite blockers, task queue, and
/// instructor intervention actions (pin tasks, assign custom task, save note).
class TeacherInterventionPanel extends StatelessWidget {
  const TeacherInterventionPanel({
    super.key,
    required this.controller,
  });

  final TeacherRecoveryController controller;

  Future<void> _openGuidanceDialog(
    BuildContext context,
    TeacherStudentRecoverySummary plan,
  ) async {
    final updatedNote = await showDialog<String>(
      context: context,
      builder: (_) => _GuidanceNoteDialog(
        studentName: plan.displayName,
        initialNote: plan.teacherGuidanceNote ?? '',
      ),
    );
    if (updatedNote != null) {
      await controller.saveGuidanceNote(updatedNote);
    }
  }

  Future<void> _openAssignTaskDialog(
    BuildContext context,
    TeacherStudentRecoverySummary plan,
  ) async {
    final payload = await showDialog<_AssignedTaskPayload>(
      context: context,
      builder: (_) => _AssignInterventionDialog(plan: plan),
    );
    if (payload == null) return;

    await controller.assignInterventionTask(
      courseId: plan.courseId,
      conceptId: payload.conceptId,
      conceptTitle: payload.conceptTitle,
      title: payload.title,
      rationale: payload.rationale,
      estimatedMinutes: payload.estimatedMinutes,
      priority: payload.priority,
      pinToTop: payload.pinToTop,
    );
  }

  @override
  Widget build(BuildContext context) {
    final plan = controller.selectedPlan;
    if (plan == null) {
      return const AppCard(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: EmptyStateView(
          icon: Icons.co_present_outlined,
          title: 'Select a student plan',
          message:
              'Choose any learner from the recovery queue to review blockers, pin priorities, or assign targeted interventions.',
        ),
      );
    }

    final colors = context.lpColors;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                plan.displayName,
                style: context.textStyles.titleLarge,
              ),
              MasteryBandBadge(
                band: plan.masteryBand,
                scorePercentage: plan.overallMasteryPercent,
                compact: true,
              ),
              if (plan.isStalled)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.dangerBackground,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Text(
                    'Stalled >=24h',
                    style: context.textStyles.labelSmall?.copyWith(
                      color: colors.danger,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${plan.email} • ${plan.courseCode} — ${plan.courseTitle}',
            style: context.textStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          StatusBanner(
            tone: BannerTone.info,
            title: 'Instructor Guidance Note',
            message:
                (plan.teacherGuidanceNote != null &&
                    plan.teacherGuidanceNote!.trim().isNotEmpty)
                ? plan.teacherGuidanceNote!
                : 'No custom guidance note added yet.',
            action: TextButton.icon(
              onPressed: controller.isSubmitting
                  ? null
                  : () => _openGuidanceDialog(context, plan),
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('Edit Note'),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Prerequisite Concept Gaps (${plan.prerequisiteNodes.length})',
            style: context.textStyles.titleSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          for (final node in plan.prerequisiteNodes) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Step ${node.topologicalOrder}: ${node.title}',
                          style: context.textStyles.titleSmall,
                        ),
                        Text(
                          node.rationale,
                          style: context.textStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  MasteryBandBadge(
                    band: node.band,
                    scorePercentage: node.masteryPercent,
                    compact: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Assigned Recovery Tasks (${plan.completedTasks}/${plan.totalTasks} done)',
                  style: context.textStyles.titleSmall,
                ),
              ),
              FilledButton.icon(
                onPressed: controller.isSubmitting
                    ? null
                    : () => _openAssignTaskDialog(context, plan),
                icon: const Icon(Icons.add_task, size: 16),
                label: const Text('Assign Task'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final task in plan.tasks) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(
                  color: task.isTeacherPinned
                      ? colors.brand.withValues(alpha: 0.5)
                      : colors.border,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(task.title, style: context.textStyles.titleSmall),
                        Text(
                          '${task.priority.label} • ${task.status.label} • '
                          '${task.dayBucketLabel} • ${task.estimatedMinutes} min',
                          style: context.textStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: task.isTeacherPinned
                        ? 'Unpin from top'
                        : 'Pin to top',
                    onPressed: controller.isSubmitting
                        ? null
                        : () => controller.toggleTaskPin(task),
                    icon: Icon(
                      task.isTeacherPinned
                          ? Icons.push_pin
                          : Icons.push_pin_outlined,
                      size: 18,
                      color: task.isTeacherPinned
                          ? colors.brand
                          : colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
        ],
      ),
    );
  }
}

class _GuidanceNoteDialog extends StatefulWidget {
  const _GuidanceNoteDialog({
    required this.studentName,
    required this.initialNote,
  });

  final String studentName;
  final String initialNote;

  @override
  State<_GuidanceNoteDialog> createState() => _GuidanceNoteDialogState();
}

class _GuidanceNoteDialogState extends State<_GuidanceNoteDialog> {
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.initialNote);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Guidance Note · ${widget.studentName}'),
      content: SizedBox(
        width: 460,
        child: TextField(
          controller: _noteController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Instructor Guidance Note',
            hintText: 'Visible on the student\'s recovery plan header',
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_noteController.text),
          child: const Text('Save Note'),
        ),
      ],
    );
  }
}

class _AssignedTaskPayload {
  const _AssignedTaskPayload({
    required this.conceptId,
    required this.conceptTitle,
    required this.title,
    required this.rationale,
    required this.estimatedMinutes,
    required this.priority,
    required this.pinToTop,
  });

  final String conceptId;
  final String conceptTitle;
  final String title;
  final String rationale;
  final int estimatedMinutes;
  final RecoveryPriority priority;
  final bool pinToTop;
}

class _AssignInterventionDialog extends StatefulWidget {
  const _AssignInterventionDialog({required this.plan});

  final TeacherStudentRecoverySummary plan;

  @override
  State<_AssignInterventionDialog> createState() =>
      _AssignInterventionDialogState();
}

class _AssignInterventionDialogState extends State<_AssignInterventionDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _rationaleController;
  late final TextEditingController _minutesController;
  late PrerequisiteConceptNode _selectedNode;
  RecoveryPriority _priority = RecoveryPriority.high;
  bool _pinToTop = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _rationaleController = TextEditingController();
    _minutesController = TextEditingController(text: '15');
    _selectedNode = widget.plan.prerequisiteNodes.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _rationaleController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _error = 'Enter a task title.');
      return;
    }
    final minutes = int.tryParse(_minutesController.text.trim()) ?? 15;
    Navigator.of(context).pop(
      _AssignedTaskPayload(
        conceptId: _selectedNode.conceptId,
        conceptTitle: _selectedNode.title,
        title: title,
        rationale: _rationaleController.text.trim(),
        estimatedMinutes: minutes.clamp(5, 90),
        priority: _priority,
        pinToTop: _pinToTop,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Assign Intervention · ${widget.plan.displayName}'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_error != null) ...[
                StatusBanner(tone: BannerTone.danger, message: _error!),
                const SizedBox(height: AppSpacing.sm),
              ],
              DropdownButtonFormField<String>(
                key: ValueKey('int-concept-${_selectedNode.conceptId}'),
                initialValue: _selectedNode.conceptId,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Target Concept'),
                items: [
                  for (final node in widget.plan.prerequisiteNodes)
                    DropdownMenuItem<String>(
                      value: node.conceptId,
                      child: Text(node.title, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (id) {
                  final match = widget.plan.prerequisiteNodes
                      .where((n) => n.conceptId == id)
                      .firstOrNull;
                  if (match != null) setState(() => _selectedNode = match);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Intervention Task Title',
                  hintText: 'e.g., Office Hours Determinant Walkthrough',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _rationaleController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Rationale / Instructions',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<RecoveryPriority>(
                      key: ValueKey('int-prio-${_priority.name}'),
                      initialValue: _priority,
                      decoration: const InputDecoration(labelText: 'Priority'),
                      items: [
                        for (final p in RecoveryPriority.values)
                          DropdownMenuItem<RecoveryPriority>(
                            value: p,
                            child: Text(p.label),
                          ),
                      ],
                      onChanged: (p) {
                        if (p != null) setState(() => _priority = p);
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: TextField(
                      controller: _minutesController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Minutes',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                value: _pinToTop,
                onChanged: (val) => setState(() => _pinToTop = val ?? true),
                title: const Text('Pin to top of student daily schedule'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Assign Task'),
        ),
      ],
    );
  }
}
