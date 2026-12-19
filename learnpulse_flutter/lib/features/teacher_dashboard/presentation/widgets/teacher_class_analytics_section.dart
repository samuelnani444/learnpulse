// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/cohort_analytics.dart';

/// Displays concept-level bottlenecks across the teacher's cohort.
class TeacherClassAnalyticsSection extends StatelessWidget {
  const TeacherClassAnalyticsSection({
    super.key,
    required this.bottlenecks,
    required this.onOpenMaterials,
    required this.onOpenDetailedAnalytics,
  });

  final List<ConceptBottleneckItem> bottlenecks;
  final VoidCallback onOpenMaterials;
  final VoidCallback onOpenDetailedAnalytics;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Class Analytics · Concept Bottlenecks',
      subtitle: 'Topics with the highest share of students below proficient',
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
                  if (i > 0) Divider(color: context.lpColors.border),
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
    );
  }
}

class _BottleneckRow extends StatelessWidget {
  const _BottleneckRow({required this.item});

  final ConceptBottleneckItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final style = colors.masteryStyle(item.band);
    final progress = (item.averageMasteryPercent / 100).clamp(0.0, 1.0);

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
                      '${item.courseCode} · ${item.studentsBelowProficient}/${item.totalAssessedStudents} students below proficient',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              MasteryBandBadge(
                band: item.band,
                scorePercentage: item.averageMasteryPercent,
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
