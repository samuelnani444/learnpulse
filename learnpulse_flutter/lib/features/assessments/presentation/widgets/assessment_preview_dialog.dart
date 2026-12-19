// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../domain/models/assessment_models.dart';

/// Displays a teacher-side preview of an assessment as students will see it,
/// without altering live repository data.
Future<void> showTeacherAssessmentPreviewDialog(
  BuildContext context,
  AssessmentDefinition assessment,
) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final colors = dialogContext.lpColors;
      return AlertDialog(
        title: Text(
          assessment.title.trim().isEmpty
              ? 'Untitled Assessment Preview'
              : assessment.title,
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 580,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const StatusBanner(
                  tone: BannerTone.info,
                  title: 'Teacher Preview Mode',
                  message:
                      'Shows question layout, marks, and student instructions. Answer keys remain hidden from students during live attempts.',
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  '${assessment.courseCode} — ${assessment.courseTitle} • '
                  '${assessment.durationMinutes} min • '
                  '${assessment.totalMarks > 0 ? assessment.totalMarks : assessment.computedQuestionMarks} marks',
                  style: dialogContext.textStyles.titleSmall,
                ),
                if (assessment.instructions.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    assessment.instructions,
                    style: dialogContext.textStyles.bodyMedium,
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                if (assessment.questions.isEmpty)
                  Text(
                    'No questions added yet.',
                    style: dialogContext.textStyles.bodyMedium,
                  )
                else
                  for (var i = 0; i < assessment.questions.length; i++) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                        border: Border.all(color: colors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Question ${i + 1} (${assessment.questions[i].type.label} • ${assessment.questions[i].marks} marks)',
                            style: dialogContext.textStyles.labelMedium
                                ?.copyWith(color: colors.brand),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            assessment.questions[i].prompt,
                            style: dialogContext.textStyles.titleSmall,
                          ),
                          if (assessment.questions[i].options.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.xs),
                            for (final opt in assessment.questions[i].options)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.radio_button_unchecked,
                                      size: 16,
                                      color: colors.textMuted,
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Expanded(
                                      child: Text(
                                        opt,
                                        style:
                                            dialogContext.textStyles.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ] else ...[
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Short-answer text input shown to students.',
                              style: dialogContext.textStyles.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
              ],
            ),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close Preview'),
          ),
        ],
      );
    },
  );
}
