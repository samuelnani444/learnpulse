// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/learning_activity.dart';

/// Displays recent assessments, completed lessons, and mastery progress events
/// with relative timestamps.
class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({
    super.key,
    required this.activities,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.loadMoreError,
    this.onLoadMore,
  });

  final List<LearningActivityItem> activities;
  final bool hasMore;
  final bool isLoadingMore;
  final String? loadMoreError;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Recent Learning Activity',
      subtitle: 'Latest assessments, lessons, and mastery milestones',
      child: activities.isEmpty
          ? const EmptyStateView(
              icon: Icons.history_outlined,
              title: 'No recent activity',
              message:
                  'Completed lessons, quizzes, and recovery check-ins will appear here.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < activities.length; i++) ...[
                  if (i > 0) Divider(color: context.lpColors.border),
                  _ActivityRow(item: activities[i]),
                ],
                if (loadMoreError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    loadMoreError!,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.lpColors.danger,
                    ),
                  ),
                ],
                if (hasMore && onLoadMore != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      key: const ValueKey(
                        'student_load_more_activities_button',
                      ),
                      onPressed: isLoadingMore ? null : onLoadMore,
                      icon: isLoadingMore
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.expand_more, size: 18),
                      label: Text(
                        isLoadingMore
                            ? 'Loading earlier activity...'
                            : 'Load earlier activity',
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final LearningActivityItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final meta = switch (item.type) {
      LearningActivityType.assessmentCompleted => (
        icon: Icons.fact_check_outlined,
        fg: colors.info,
        bg: colors.infoBackground,
      ),
      LearningActivityType.lessonReviewed => (
        icon: Icons.menu_book_outlined,
        fg: colors.textSecondary,
        bg: colors.surfaceSubtle,
      ),
      LearningActivityType.masteryImproved => (
        icon: Icons.trending_up_rounded,
        fg: colors.success,
        bg: colors.successBackground,
      ),
      LearningActivityType.recoveryTaskCompleted => (
        icon: Icons.task_alt_rounded,
        fg: colors.brand,
        bg: colors.brandSubtle,
      ),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: meta.bg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: Icon(meta.icon, size: 18, color: meta.fg),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: context.textStyles.titleSmall?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      _relativeTimestamp(item.occurredAt),
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${item.courseCode} · ${item.outcomeSummary}',
                  style: context.textStyles.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _relativeTimestamp(DateTime occurredAt) {
    final diff = DateTime.now().difference(occurredAt);
    if (diff.inMinutes < 60) {
      final mins = diff.inMinutes.clamp(1, 59);
      return '${mins}m ago';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    }
    if (diff.inDays == 1) return 'Yesterday';
    return '${diff.inDays}d ago';
  }
}
