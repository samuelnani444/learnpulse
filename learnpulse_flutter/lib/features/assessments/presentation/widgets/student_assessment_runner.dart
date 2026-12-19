// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/assessment_models.dart';
import '../controllers/student_assessments_controller.dart';

/// Displays pre-start instructions and a start confirmation prompt for an
/// available student assessment.
class StudentAssessmentInstructionsView extends StatelessWidget {
  const StudentAssessmentInstructionsView({
    super.key,
    required this.controller,
  });

  final StudentAssessmentsController controller;

  Future<void> _confirmStart(BuildContext context) async {
    final item = controller.selectedAssessment;
    if (item == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Start Assessment?'),
        content: Text(
          'Begin "${item.title}"? The ${item.durationMinutes}-minute simulated '
          'timer will start immediately.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not Yet'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Begin Now'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.startSelectedAssessment();
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = controller.selectedAssessment;
    if (item == null) return const SizedBox.shrink();
    final colors = context.lpColors;
    final canStart = item.bucket == StudentAssessmentBucket.available;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Back to assessments',
                onPressed: controller.returnToList,
                icon: const Icon(Icons.arrow_back),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  item.title,
                  style: context.textStyles.headlineSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${item.courseCode} — ${item.courseTitle} • ${item.subject}',
            style: context.textStyles.titleSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              _InfoChip(
                icon: Icons.timer_outlined,
                label: '${item.durationMinutes} minutes',
                colors: colors,
              ),
              _InfoChip(
                icon: Icons.quiz_outlined,
                label: '${item.questionCount} questions',
                colors: colors,
              ),
              _InfoChip(
                icon: Icons.grade_outlined,
                label: '${item.totalMarks} total marks',
                colors: colors,
              ),
              _InfoChip(
                icon: Icons.info_outline,
                label: 'Status: ${item.bucket.label}',
                colors: colors,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(item.description, style: context.textStyles.bodyMedium),
          const SizedBox(height: AppSpacing.md),
          Container(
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
                Text('Instructions', style: context.textStyles.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.instructions,
                  style: context.textStyles.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const StatusBanner(
            tone: BannerTone.info,
            title: 'Development Session Notice',
            message:
                'Answer keys remain hidden prior to submission. Scoring runs via local simulated grading fixtures until Serverpod grading endpoints are connected.',
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              OutlinedButton(
                onPressed: controller.returnToList,
                child: const Text('Back to Assessments'),
              ),
              if (canStart)
                FilledButton.icon(
                  onPressed: controller.isStartingAttempt
                      ? null
                      : () => _confirmStart(context),
                  icon: const Icon(Icons.play_arrow, size: 18),
                  label: Text(
                    controller.isStartingAttempt
                        ? 'Starting...'
                        : 'Start Assessment',
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Interactive timed quiz runner supporting question navigation, MCQ / True-False /
/// Short Answer entry, progress tracking, and submission confirmation.
class StudentAssessmentRunnerView extends StatefulWidget {
  const StudentAssessmentRunnerView({
    super.key,
    required this.controller,
  });

  final StudentAssessmentsController controller;

  @override
  State<StudentAssessmentRunnerView> createState() =>
      _StudentAssessmentRunnerViewState();
}

class _StudentAssessmentRunnerViewState
    extends State<StudentAssessmentRunnerView> {
  late final TextEditingController _shortAnswerController;
  String? _boundQuestionId;

  @override
  void initState() {
    super.initState();
    _shortAnswerController = TextEditingController();
    _syncShortAnswer();
  }

  @override
  void didUpdateWidget(covariant StudentAssessmentRunnerView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncShortAnswer();
  }

  void _syncShortAnswer() {
    final question = widget.controller.currentQuestion;
    if (question == null) return;
    if (_boundQuestionId != question.questionId) {
      _boundQuestionId = question.questionId;
      _shortAnswerController.text =
          widget.controller.answers[question.questionId] ?? '';
    }
  }

  @override
  void dispose() {
    _shortAnswerController.dispose();
    super.dispose();
  }

  Future<void> _confirmSubmit() async {
    final session = widget.controller.activeSession;
    if (session == null) return;
    final total = session.questions.length;
    final answered = widget.controller.answeredCount;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Submit Assessment?'),
        content: Text(
          'You have answered $answered of $total questions. '
          'In development mode, simulated grading will compute feedback immediately.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep Reviewing'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Submit Answers'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await widget.controller.submitActiveAssessment();
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final session = controller.activeSession;
    final question = controller.currentQuestion;
    if (session == null || question == null) return const SizedBox.shrink();

    _syncShortAnswer();
    final colors = context.lpColors;
    final total = session.questions.length;
    final currentIdx = controller.currentQuestionIndex;
    final selectedValue = controller.answers[question.questionId];

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                session.assessment.title,
                style: context.textStyles.titleLarge,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: controller.remainingSeconds < 120
                      ? colors.warningBackground
                      : colors.infoBackground,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color:
                        (controller.remainingSeconds < 120
                                ? colors.warning
                                : colors.info)
                            .withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: controller.remainingSeconds < 120
                          ? colors.warning
                          : colors.info,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Time Left: ${controller.formattedRemainingTime}',
                      style: context.textStyles.labelMedium?.copyWith(
                        color: controller.remainingSeconds < 120
                            ? colors.warning
                            : colors.info,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Question ${currentIdx + 1} of $total • ${controller.answeredCount} answered • ${question.marks} marks',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          LinearProgressIndicator(value: (currentIdx + 1) / total),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (var i = 0; i < total; i++)
                _QuestionNavChip(
                  index: i,
                  isCurrent: i == currentIdx,
                  isAnswered:
                      (controller.answers[session.questions[i].questionId] ??
                              '')
                          .trim()
                          .isNotEmpty,
                  colors: colors,
                  onTap: () => controller.goToQuestion(i),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(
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
                Text(
                  question.type.label,
                  style: context.textStyles.labelMedium?.copyWith(
                    color: colors.brand,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  question.prompt,
                  style: context.textStyles.titleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                if (question.type == QuestionType.shortAnswer)
                  TextField(
                    controller: _shortAnswerController,
                    onChanged: (value) =>
                        controller.setAnswer(question.questionId, value),
                    decoration: const InputDecoration(
                      labelText: 'Your Answer',
                      hintText: 'Type your response here...',
                    ),
                  )
                else
                  for (
                    var optIdx = 0;
                    optIdx < question.options.length;
                    optIdx++
                  ) ...[
                    _SelectableOptionTile(
                      label: question.type == QuestionType.multipleChoice
                          ? '${String.fromCharCode(65 + optIdx)}. ${question.options[optIdx]}'
                          : question.options[optIdx],
                      isSelected: selectedValue == '$optIdx',
                      colors: colors,
                      onTap: () =>
                          controller.setAnswer(question.questionId, '$optIdx'),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                OutlinedButton.icon(
                  onPressed: currentIdx > 0
                      ? controller.previousQuestion
                      : null,
                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: const Text('Previous'),
                ),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (currentIdx < total - 1)
                      FilledButton.tonalIcon(
                        onPressed: controller.nextQuestion,
                        icon: const Icon(Icons.arrow_forward, size: 18),
                        label: const Text('Next'),
                      ),
                    FilledButton.icon(
                      onPressed: controller.isSubmitting
                          ? null
                          : _confirmSubmit,
                      icon: const Icon(Icons.check_circle_outline, size: 18),
                      label: Text(
                        controller.isSubmitting
                            ? 'Submitting...'
                            : 'Submit Assessment',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.colors,
  });

  final IconData icon;
  final String label;
  final LearnPulseColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colors.textSecondary),
          const SizedBox(width: 6),
          Text(label, style: context.textStyles.labelSmall),
        ],
      ),
    );
  }
}

class _QuestionNavChip extends StatelessWidget {
  const _QuestionNavChip({
    required this.index,
    required this.isCurrent,
    required this.isAnswered,
    required this.colors,
    required this.onTap,
  });

  final int index;
  final bool isCurrent;
  final bool isAnswered;
  final LearnPulseColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isCurrent
        ? colors.brand
        : (isAnswered ? colors.successBackground : colors.surfaceSubtle);
    final fg = isCurrent
        ? Colors.white
        : (isAnswered ? colors.success : colors.textSecondary);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: Border.all(
            color: isCurrent ? colors.brand : colors.border,
          ),
        ),
        child: Text(
          'Q${index + 1}',
          style: context.textStyles.labelMedium?.copyWith(color: fg),
        ),
      ),
    );
  }
}

class _SelectableOptionTile extends StatelessWidget {
  const _SelectableOptionTile({
    required this.label,
    required this.isSelected,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final LearnPulseColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.sm + 2),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.brandSubtle.withValues(alpha: 0.65)
              : colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: Border.all(
            color: isSelected ? colors.brand : colors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 18,
              color: isSelected ? colors.brand : colors.textMuted,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: context.textStyles.bodyMedium?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
