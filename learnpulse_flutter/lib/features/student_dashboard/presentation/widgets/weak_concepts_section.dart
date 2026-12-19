// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/mastery_overview.dart';

/// Displays concepts requiring reinforcement with mastery bands, progress
/// indicators, and direct recovery/practice actions.
class WeakConceptsSection extends StatelessWidget {
  const WeakConceptsSection({
    super.key,
    required this.concepts,
    required this.onSelectAction,
  });

  final List<WeakConceptItem> concepts;
  final ValueChanged<WeakConceptItem> onSelectAction;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: 'Concepts Needing Attention',
      subtitle: 'Lower-mastery topics prioritized for targeted reinforcement',
      child: concepts.isEmpty
          ? const EmptyStateView(
              icon: Icons.verified_outlined,
              title: 'No critical concept gaps',
              message:
                  'All assessed concepts are currently at or above proficient mastery.',
            )
          : Column(
              children: [
                for (var i = 0; i < concepts.length; i++) ...[
                  if (i > 0) Divider(color: context.lpColors.border),
                  _WeakConceptRow(
                    concept: concepts[i],
                    onSelectAction: () => onSelectAction(concepts[i]),
                  ),
                ],
              ],
            ),
    );
  }
}

class _WeakConceptRow extends StatelessWidget {
  const _WeakConceptRow({
    required this.concept,
    required this.onSelectAction,
  });

  final WeakConceptItem concept;
  final VoidCallback onSelectAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final style = colors.masteryStyle(concept.band);
    final progress = (concept.masteryPercent / 100).clamp(0.0, 1.0);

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
                    Text(
                      concept.title,
                      style: context.textStyles.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${concept.courseCode} · Confidence ${concept.confidencePercent.round()}%',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              MasteryBandBadge(
                band: concept.band,
                scorePercentage: concept.masteryPercent,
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
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  concept.suggestedAction,
                  style: context.textStyles.bodySmall,
                ),
                TextButton.icon(
                  onPressed: onSelectAction,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: Text(
                    concept.targetRouteHint == 'assessments'
                        ? 'Practice'
                        : 'Recover',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
