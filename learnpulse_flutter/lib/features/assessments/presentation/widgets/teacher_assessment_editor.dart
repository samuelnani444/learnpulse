// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/assessment_models.dart';
import '../controllers/teacher_assessments_controller.dart';

/// Full-featured assessment authoring workspace for creating/editing metadata,
/// configuring schedule & duration, and managing MCQ, True/False, and Short-Answer
/// questions.
class TeacherAssessmentEditor extends StatefulWidget {
  const TeacherAssessmentEditor({
    super.key,
    required this.controller,
    required this.onPreviewDraft,
  });

  final TeacherAssessmentsController controller;
  final ValueChanged<AssessmentDefinition> onPreviewDraft;

  @override
  State<TeacherAssessmentEditor> createState() =>
      _TeacherAssessmentEditorState();
}

class _TeacherAssessmentEditorState extends State<TeacherAssessmentEditor> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _durationController;
  late final TextEditingController _marksController;
  String? _boundAssessmentKey;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _instructionsController = TextEditingController();
    _durationController = TextEditingController();
    _marksController = TextEditingController();
    _syncControllersFromDraft();
  }

  @override
  void didUpdateWidget(covariant TeacherAssessmentEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncControllersFromDraft();
  }

  void _syncControllersFromDraft() {
    final draft = widget.controller.editingDraft;
    if (draft == null) return;
    final key = '${draft.assessmentId}:${draft.status.name}';
    if (_boundAssessmentKey != key) {
      _boundAssessmentKey = key;
      _titleController.text = draft.title;
      _descriptionController.text = draft.description;
      _instructionsController.text = draft.instructions;
      _durationController.text = '${draft.durationMinutes}';
      _marksController.text = '${draft.totalMarks}';
    } else if (_marksController.text != '${draft.totalMarks}' &&
        draft.totalMarks == draft.computedQuestionMarks) {
      _marksController.text = '${draft.totalMarks}';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _instructionsController.dispose();
    _durationController.dispose();
    _marksController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final draft = widget.controller.editingDraft;
    if (draft == null) return;
    final initial = isStart ? draft.startDate : draft.dueDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked == null) return;
    if (isStart) {
      widget.controller.updateDraftFields(startDate: picked);
    } else {
      widget.controller.updateDraftFields(dueDate: picked);
    }
  }

  Future<void> _openQuestionDialog({AssessmentQuestion? existing}) async {
    final result = await showDialog<AssessmentQuestion>(
      context: context,
      builder: (_) => _QuestionEditorDialog(existing: existing),
    );
    if (result == null) return;
    if (existing == null) {
      widget.controller.addQuestion(result);
    } else {
      widget.controller.updateQuestion(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final draft = controller.editingDraft;
    if (draft == null) return const SizedBox.shrink();

    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Back to assessments',
                        onPressed: controller.isSaving
                            ? null
                            : controller.cancelEditing,
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        draft.assessmentId.isEmpty
                            ? 'Create New Assessment'
                            : 'Edit Assessment',
                        style: context.textStyles.headlineSmall,
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => widget.onPreviewDraft(draft),
                        icon: const Icon(Icons.visibility_outlined, size: 18),
                        label: const Text('Preview'),
                      ),
                      OutlinedButton(
                        onPressed: controller.isSaving
                            ? null
                            : controller.cancelEditing,
                        child: const Text('Cancel'),
                      ),
                    ],
                  ),
                ],
              ),
              if (controller.editorError != null) ...[
                const SizedBox(height: AppSpacing.md),
                StatusBanner(
                  tone: BannerTone.danger,
                  title: 'Please check assessment fields',
                  message: controller.editorError!,
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _titleController,
                onChanged: (value) =>
                    controller.updateDraftFields(title: value),
                decoration: const InputDecoration(
                  labelText: 'Assessment Title',
                  hintText: 'e.g., Graph Shortest Paths Checkpoint',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _descriptionController,
                maxLines: 2,
                onChanged: (value) =>
                    controller.updateDraftFields(description: value),
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Topics and skills covered in this assessment',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _instructionsController,
                maxLines: 2,
                onChanged: (value) =>
                    controller.updateDraftFields(instructions: value),
                decoration: const InputDecoration(
                  labelText: 'Student Instructions',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  SizedBox(
                    width: isMobile ? double.infinity : 280,
                    child: DropdownButtonFormField<String>(
                      key: ValueKey('editor-course-${draft.courseId}'),
                      initialValue: draft.courseId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Associated Course',
                      ),
                      items: [
                        for (final course in controller.courses)
                          DropdownMenuItem<String>(
                            value: course.courseId,
                            child: Text(
                              '${course.code} — ${course.title}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (courseId) {
                        if (courseId != null) {
                          controller.updateDraftFields(courseId: courseId);
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    width: isMobile ? double.infinity : 160,
                    child: TextField(
                      controller: _durationController,
                      keyboardType: TextInputType.number,
                      onChanged: (val) {
                        final parsed = int.tryParse(val.trim());
                        if (parsed != null) {
                          controller.updateDraftFields(durationMinutes: parsed);
                        }
                      },
                      decoration: const InputDecoration(
                        labelText: 'Duration (min)',
                      ),
                    ),
                  ),
                  SizedBox(
                    width: isMobile ? double.infinity : 160,
                    child: TextField(
                      controller: _marksController,
                      keyboardType: TextInputType.number,
                      onChanged: (val) {
                        final parsed = int.tryParse(val.trim());
                        if (parsed != null) {
                          controller.updateDraftFields(totalMarks: parsed);
                        }
                      },
                      decoration: const InputDecoration(
                        labelText: 'Total Marks',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _pickDate(isStart: true),
                    icon: const Icon(Icons.event_outlined, size: 18),
                    label: Text('Start: ${_formatDate(draft.startDate)}'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _pickDate(isStart: false),
                    icon: const Icon(Icons.event_available_outlined, size: 18),
                    label: Text('Due: ${_formatDate(draft.dueDate)}'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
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
                          'Question Builder (${draft.questions.length})',
                          style: context.textStyles.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Total question marks: ${draft.computedQuestionMarks}. Supports Multiple Choice, True / False, and Short Answer.',
                          style: context.textStyles.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _openQuestionDialog(),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Question'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if (draft.questions.isEmpty)
                EmptyStateView(
                  icon: Icons.quiz_outlined,
                  title: 'No questions added yet',
                  message:
                      'Add at least one Multiple Choice, True/False, or Short Answer question before publishing.',
                  actionLabel: 'Add First Question',
                  onAction: () => _openQuestionDialog(),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < draft.questions.length; i++) ...[
                      _EditableQuestionCard(
                        index: i,
                        question: draft.questions[i],
                        colors: colors,
                        onEdit: () =>
                            _openQuestionDialog(existing: draft.questions[i]),
                        onDelete: () => controller.deleteQuestion(
                          draft.questions[i].questionId,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
                ),
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    OutlinedButton.icon(
                      onPressed: controller.isSaving
                          ? null
                          : () => controller.saveDraft(publish: false),
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: const Text('Save as Draft'),
                    ),
                    FilledButton.icon(
                      onPressed: controller.isSaving
                          ? null
                          : () => controller.saveDraft(publish: true),
                      icon: const Icon(Icons.publish_outlined, size: 18),
                      label: Text(
                        controller.isSaving
                            ? 'Saving...'
                            : 'Publish Assessment',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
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

class _EditableQuestionCard extends StatelessWidget {
  const _EditableQuestionCard({
    required this.index,
    required this.question,
    required this.colors,
    required this.onEdit,
    required this.onDelete,
  });

  final int index;
  final AssessmentQuestion question;
  final LearnPulseColors colors;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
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
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.brandSubtle,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  'Q${index + 1} • ${question.type.label}',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: colors.brand,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(color: colors.border),
                ),
                child: Text(
                  '${question.marks} marks',
                  style: context.textStyles.labelSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(question.prompt, style: context.textStyles.titleSmall),
          if (question.options.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            for (var i = 0; i < question.options.length; i++)
              Text(
                '${String.fromCharCode(65 + i)}. ${question.options[i]}'
                '${'$i' == question.correctAnswer ? ' (Correct)' : ''}',
                style: context.textStyles.bodySmall?.copyWith(
                  color: '$i' == question.correctAnswer
                      ? colors.success
                      : colors.textSecondary,
                  fontWeight: '$i' == question.correctAnswer
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
          ] else ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Expected Answer: ${question.correctAnswer}',
              style: context.textStyles.bodySmall?.copyWith(
                color: colors.success,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (question.explanation != null &&
              question.explanation!.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Explanation: ${question.explanation}',
              style: context.textStyles.bodySmall,
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            children: [
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit Question'),
              ),
              TextButton.icon(
                onPressed: onDelete,
                icon: Icon(
                  Icons.delete_outline,
                  size: 16,
                  color: colors.danger,
                ),
                label: Text(
                  'Remove',
                  style: TextStyle(color: colors.danger),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuestionEditorDialog extends StatefulWidget {
  const _QuestionEditorDialog({this.existing});

  final AssessmentQuestion? existing;

  @override
  State<_QuestionEditorDialog> createState() => _QuestionEditorDialogState();
}

class _QuestionEditorDialogState extends State<_QuestionEditorDialog> {
  late QuestionType _type;
  late final TextEditingController _promptController;
  late final TextEditingController _marksController;
  late final TextEditingController _explanationController;
  late final TextEditingController _shortAnswerController;
  late final List<TextEditingController> _optionControllers;
  int _selectedMcqIndex = 0;
  int _selectedTfIndex = 0;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _type = existing?.type ?? QuestionType.multipleChoice;
    _promptController = TextEditingController(text: existing?.prompt ?? '');
    _marksController = TextEditingController(
      text: '${existing?.marks ?? 5}',
    );
    _explanationController = TextEditingController(
      text: existing?.explanation ?? '',
    );
    _shortAnswerController = TextEditingController(
      text: _type == QuestionType.shortAnswer
          ? (existing?.correctAnswer ?? '')
          : '',
    );

    final initialOptions =
        (existing != null &&
            existing.type == QuestionType.multipleChoice &&
            existing.options.length >= 2)
        ? existing.options
        : const ['Option A', 'Option B', 'Option C', 'Option D'];
    _optionControllers = [
      for (final opt in initialOptions) TextEditingController(text: opt),
    ];

    if (_type == QuestionType.multipleChoice && existing != null) {
      _selectedMcqIndex = int.tryParse(existing.correctAnswer) ?? 0;
    } else if (_type == QuestionType.trueFalse && existing != null) {
      _selectedTfIndex = int.tryParse(existing.correctAnswer) ?? 0;
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    _marksController.dispose();
    _explanationController.dispose();
    _shortAnswerController.dispose();
    for (final c in _optionControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final prompt = _promptController.text.trim();
    if (prompt.isEmpty) {
      setState(() => _validationError = 'Question prompt is required.');
      return;
    }
    final marks = int.tryParse(_marksController.text.trim()) ?? 0;
    if (marks <= 0) {
      setState(() => _validationError = 'Marks must be greater than 0.');
      return;
    }

    final List<String> options;
    final String correctAnswer;

    switch (_type) {
      case QuestionType.multipleChoice:
        options = [
          for (final c in _optionControllers)
            if (c.text.trim().isNotEmpty) c.text.trim(),
        ];
        if (options.length < 2) {
          setState(
            () => _validationError = 'Provide at least 2 non-empty options.',
          );
          return;
        }
        final safeIdx = _selectedMcqIndex.clamp(0, options.length - 1);
        correctAnswer = '$safeIdx';
      case QuestionType.trueFalse:
        options = const ['True', 'False'];
        correctAnswer = '$_selectedTfIndex';
      case QuestionType.shortAnswer:
        options = const [];
        correctAnswer = _shortAnswerController.text.trim();
        if (correctAnswer.isEmpty) {
          setState(
            () => _validationError =
                'Provide a canonical answer for simulated short-answer checking.',
          );
          return;
        }
    }

    final explanation = _explanationController.text.trim();
    Navigator.of(context).pop(
      AssessmentQuestion(
        questionId: widget.existing?.questionId ?? '',
        type: _type,
        prompt: prompt,
        options: options,
        correctAnswer: correctAnswer,
        marks: marks,
        explanation: explanation.isEmpty ? null : explanation,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Add Question' : 'Edit Question'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_validationError != null) ...[
                StatusBanner(
                  tone: BannerTone.danger,
                  message: _validationError!,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              DropdownButtonFormField<QuestionType>(
                key: ValueKey('q-type-${_type.name}'),
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Question Type'),
                items: [
                  for (final t in QuestionType.values)
                    DropdownMenuItem<QuestionType>(
                      value: t,
                      child: Text(t.label),
                    ),
                ],
                onChanged: (next) {
                  if (next == null) return;
                  setState(() {
                    _type = next;
                    _validationError = null;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _promptController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Question Prompt',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _marksController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Marks / Points'),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_type == QuestionType.multipleChoice) ...[
                Text(
                  'Answer Options (select correct answer)',
                  style: context.textStyles.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                for (var i = 0; i < _optionControllers.length; i++) ...[
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Mark as correct answer',
                        onPressed: () => setState(() => _selectedMcqIndex = i),
                        icon: Icon(
                          _selectedMcqIndex == i
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: _selectedMcqIndex == i
                              ? context.lpColors.brand
                              : context.lpColors.textMuted,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: _optionControllers[i],
                          decoration: InputDecoration(
                            labelText: 'Option ${String.fromCharCode(65 + i)}',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
              ] else if (_type == QuestionType.trueFalse) ...[
                Text(
                  'Correct Answer',
                  style: context.textStyles.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    ChoiceChip(
                      label: const Text('True'),
                      selected: _selectedTfIndex == 0,
                      onSelected: (_) => setState(() => _selectedTfIndex = 0),
                    ),
                    ChoiceChip(
                      label: const Text('False'),
                      selected: _selectedTfIndex == 1,
                      onSelected: (_) => setState(() => _selectedTfIndex = 1),
                    ),
                  ],
                ),
              ] else ...[
                TextField(
                  controller: _shortAnswerController,
                  decoration: const InputDecoration(
                    labelText: 'Canonical Correct Answer',
                    hintText: 'e.g., O(N*W) or Trace',
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _explanationController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Explanation (optional, shown after submission)',
                ),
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
          onPressed: _save,
          child: Text(widget.existing == null ? 'Add Question' : 'Save'),
        ),
      ],
    );
  }
}
