// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/recommended_activity.dart';

/// Displays prioritized next learning actions and recovery recommendations.
class RecommendedActivitiesSection extends StatelessWidget {
  const RecommendedActivitiesSection({
    super.key,
    required this.recommendations,
    required this.onOpenRecommendation,
  });

  final List<RecommendedActivityItem> recommendations;
  final ValueChanged<RecommendedActivityItem> onOpenRecommendation;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Recommended Learning Activities',
      subtitle: 'Prioritized next steps based on mastery and prerequisites',
      child: recommendations.isEmpty
          ? const EmptyStateView(
              icon: Icons.route_outlined,
              title: 'No recommendations right now',
              message:
                  'Complete an assessment to generate personalized recovery suggestions.',
            )
          : Column(
              children: [
                for (var i = 0; i < recommendations.length; i++) ...[
                  if (i > 0) Divider(color: context.lpColors.border),
                  _RecommendationRow(
                    item: recommendations[i],
                    onAction: () => onOpenRecommendation(recommendations[i]),
                  ),
                ],
              ],
            ),
    );
  }
}

class _RecommendationRow extends StatelessWidget {
  const _RecommendationRow({
    required this.item,
    required this.onAction,
  });

  final RecommendedActivityItem item;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final priorityMeta = switch (item.priority) {
      RecommendationPriority.high => (
        label: 'High Priority',
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
      RecommendationPriority.medium => (
        label: 'Medium Priority',
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      RecommendationPriority.routine => (
        label: 'Routine',
        fg: colors.info,
        bg: colors.infoBackground,
      ),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xxs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: priorityMeta.bg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  priorityMeta.label,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: priorityMeta.fg,
                  ),
                ),
              ),
              Text(
                '${item.courseCode} · ~${item.estimatedMinutes} min',
                style: context.textStyles.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(item.title, style: context.textStyles.titleMedium),
          const SizedBox(height: 2),
          Text(item.rationale, style: context.textStyles.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: onAction,
              icon: Icon(_kindIcon(item.kind), size: 17),
              label: Text(item.actionLabel),
            ),
          ),
        ],
      ),
    );
  }

  IconData _kindIcon(RecommendedActivityKind kind) {
    return switch (kind) {
      RecommendedActivityKind.practiceQuiz => Icons.quiz_outlined,
      RecommendedActivityKind.conceptReview => Icons.menu_book_outlined,
      RecommendedActivityKind.prerequisiteRecovery => Icons.route_outlined,
    };
  }
}
