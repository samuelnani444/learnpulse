// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/recovery_models.dart';

/// Visualizes the topologically sorted prerequisite concept sequence showing
/// root blockers, dependent downstream concepts, and diagnostic triggers.
class PrerequisiteChainCard extends StatelessWidget {
  const PrerequisiteChainCard({
    super.key,
    required this.nodes,
  });

  final List<PrerequisiteConceptNode> nodes;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final titleById = {for (final n in nodes) n.conceptId: n.title};

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_tree_outlined, color: colors.brand, size: 20),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  'Prerequisite Recovery Sequence',
                  style: context.textStyles.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'Topologically ordered so root prerequisites are strengthened before dependent concepts',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          if (nodes.isEmpty)
            const EmptyStateView(
              icon: Icons.verified_outlined,
              title: 'No prerequisite blockers',
              message:
                  'All concepts matching the active filter are currently above threshold.',
            )
          else
            Column(
              children: [
                for (var i = 0; i < nodes.length; i++) ...[
                  _PrerequisiteNodeCard(
                    node: nodes[i],
                    titleById: titleById,
                    colors: colors,
                  ),
                  if (i < nodes.length - 1)
                    const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _PrerequisiteNodeCard extends StatelessWidget {
  const _PrerequisiteNodeCard({
    required this.node,
    required this.titleById,
    required this.colors,
  });

  final PrerequisiteConceptNode node;
  final Map<String, String> titleById;
  final LearnPulseColors colors;

  @override
  Widget build(BuildContext context) {
    final prereqNames = node.prerequisiteIds
        .map((id) => titleById[id] ?? id)
        .join(', ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: node.isRootBlocker
              ? colors.warning.withValues(alpha: 0.45)
              : colors.border,
        ),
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
                  'Step ${node.topologicalOrder} • ${node.courseCode}',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: colors.brand,
                  ),
                ),
              ),
              if (node.isRootBlocker)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.warningBackground,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: Text(
                    'Root Prerequisite',
                    style: context.textStyles.labelSmall?.copyWith(
                      color: colors.warning,
                    ),
                  ),
                ),
              MasteryBandBadge(
                band: node.band,
                scorePercentage: node.masteryPercent,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(node.title, style: context.textStyles.titleSmall),
          const SizedBox(height: 2),
          Text(node.rationale, style: context.textStyles.bodySmall),
          if (prereqNames.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Depends on: $prereqNames',
              style: context.textStyles.labelSmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
          if (node.evidence != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: colors.infoBackground,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Text(
                'Diagnostic Trigger: ${node.evidence!.assessmentTitle} '
                '(${node.evidence!.scorePercent.round()}% · ${node.evidence!.missedQuestionsCount} missed)',
                style: context.textStyles.labelSmall?.copyWith(
                  color: colors.info,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
