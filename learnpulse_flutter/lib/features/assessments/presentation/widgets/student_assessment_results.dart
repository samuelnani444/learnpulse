// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../domain/models/assessment_models.dart';

/// Displays post-submission score, percentage, per-question correctness, and
/// explanations with an explicit simulated-grading disclosure.
class StudentAssessmentResultsView extends StatelessWidget {
  const StudentAssessmentResultsView({
    super.key,
    required this.result,
    required this.onBackToList,
  });

  final AssessmentAttemptResult result;
  final VoidCallback onBackToList;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final correctCount = result.feedback.where((f) => f.isCorrect).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Back to assessments',
                    onPressed: onBackToList,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      result.assessmentTitle,
                      style: context.textStyles.headlineSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${result.courseCode} — ${result.courseTitle}',
                style: context.textStyles.titleSmall,
              ),
              if (result.isSimulatedGrading) ...[
                const SizedBox(height: AppSpacing.md),
                const StatusBanner(
                  tone: BannerTone.warning,
                  title: 'Simulated Development Grading',
                  message:
                      'Score and answer review below were computed in local development memory. Official scoring will execute server-side in production.',
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              ResponsiveGrid(
                desktopColumns: 3,
                tabletColumns: 3,
                mobileColumns: 1,
                spacing: AppSpacing.md,
                children: [
                  MetricTile(
                    label: 'Score',
                    value: '${result.scoreEarned} / ${result.totalMarks}',
                    icon: Icons.score_outlined,
                    trend: MetricTrend.neutral,
                    trendLabel: 'Marks earned',
                  ),
                  MetricTile(
                    label: 'Percentage',
                    value: '${result.percentage.toStringAsFixed(1)}%',
                    icon: Icons.percent_outlined,
                    trend: result.percentage >= 70
                        ? MetricTrend.up
                        : MetricTrend.down,
                    trendLabel: result.percentage >= 70
                        ? 'Proficiency met'
                        : 'Needs review',
                  ),
                  MetricTile(
                    label: 'Correct Answers',
                    value: '$correctCount / ${result.feedback.length}',
                    icon: Icons.fact_check_outlined,
                    trend: MetricTrend.neutral,
                    trendLabel: 'Questions reviewed',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton.icon(
                onPressed: onBackToList,
                icon: const Icon(Icons.arrow_back, size: 18),
                label: const Text('Back to Assessments'),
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
              Text(
                'Attempt Answer Review (${result.feedback.length})',
                style: context.textStyles.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              for (var i = 0; i < result.feedback.length; i++) ...[
                _FeedbackCard(
                  index: i,
                  item: result.feedback[i],
                  colors: colors,
                ),
                if (i < result.feedback.length - 1)
                  const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    required this.index,
    required this.item,
    required this.colors,
  });

  final int index;
  final QuestionFeedbackItem item;
  final LearnPulseColors colors;

  @override
  Widget build(BuildContext context) {
    final fg = item.isCorrect ? colors.success : colors.danger;
    final bg = item.isCorrect
        ? colors.successBackground
        : colors.dangerBackground;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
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
                  color: bg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  item.isCorrect ? 'Correct' : 'Incorrect',
                  style: context.textStyles.labelSmall?.copyWith(color: fg),
                ),
              ),
              Text(
                'Q${index + 1} • ${item.marksEarned}/${item.maxMarks} marks',
                style: context.textStyles.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(item.prompt, style: context.textStyles.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Your answer: ${item.submittedAnswerDisplay}',
            style: context.textStyles.bodyMedium?.copyWith(color: fg),
          ),
          if (!item.isCorrect)
            Text(
              'Expected answer: ${item.correctAnswerDisplay}',
              style: context.textStyles.bodyMedium?.copyWith(
                color: colors.success,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (item.explanation != null &&
              item.explanation!.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Explanation: ${item.explanation}',
              style: context.textStyles.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
