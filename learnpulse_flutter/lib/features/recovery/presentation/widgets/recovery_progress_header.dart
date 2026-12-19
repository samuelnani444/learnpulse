// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../domain/models/recovery_models.dart';

/// Displays recovery KPI tiles, configurable daily study budget chips, and
/// instructor guidance notes.
class RecoveryProgressHeader extends StatelessWidget {
  const RecoveryProgressHeader({
    super.key,
    required this.plan,
    required this.isUpdating,
    required this.onChangeBudget,
  });

  final StudentRecoveryPlanSnapshot plan;
  final bool isUpdating;
  final ValueChanged<int> onChangeBudget;

  static const List<int> budgetPresets = [15, 30, 45, 60];

  @override
  Widget build(BuildContext context) {
    final pct = plan.completionPercent.round();
    final blockerCount = plan.prerequisiteNodes
        .where((n) => n.isRootBlocker)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (plan.teacherGuidanceNote != null &&
            plan.teacherGuidanceNote!.trim().isNotEmpty) ...[
          StatusBanner(
            tone: BannerTone.info,
            title: 'Instructor Guidance Note',
            message: plan.teacherGuidanceNote!,
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        ResponsiveGrid(
          desktopColumns: 4,
          tabletColumns: 2,
          mobileColumns: 1,
          spacing: AppSpacing.md,
          children: [
            MetricTile(
              label: 'Recovery Progress',
              value: '$pct%',
              icon: Icons.track_changes_outlined,
              trend: pct >= 50 ? MetricTrend.up : MetricTrend.neutral,
              trendLabel: '${plan.completedTasks}/${plan.totalTasks} done',
              caption: plan.lifecycle.label,
            ),
            MetricTile(
              label: 'Daily Study Budget',
              value: '${plan.dailyMinutesBudget} min',
              icon: Icons.schedule_outlined,
              trend: MetricTrend.neutral,
              trendLabel: '${plan.todayPlannedMinutes} min today',
              caption: 'Day planner',
            ),
            MetricTile(
              label: 'Concepts to Recover',
              value: '${plan.prerequisiteNodes.length}',
              icon: Icons.account_tree_outlined,
              trend: blockerCount > 0 ? MetricTrend.down : MetricTrend.up,
              trendLabel: '$blockerCount blocker(s)',
              caption: 'Topological order',
            ),
            MetricTile(
              label: 'Remaining Tasks',
              value: '${plan.remainingTasks}',
              icon: Icons.checklist_outlined,
              trend: MetricTrend.neutral,
              trendLabel: '${plan.inProgressTasks} active',
              caption: 'Across courses',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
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
                          'Daily Study Budget & Target Progress',
                          style: context.textStyles.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Adjusting your daily budget automatically re-allocates pending tasks across Day 1, Day 2, and beyond.',
                          style: context.textStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final minutes in budgetPresets)
                    ChoiceChip(
                      label: Text('$minutes min/day'),
                      selected: plan.dailyMinutesBudget == minutes,
                      onSelected: isUpdating
                          ? null
                          : (_) => onChangeBudget(minutes),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                child: LinearProgressIndicator(
                  value: plan.totalTasks == 0
                      ? 0
                      : (plan.completedTasks / plan.totalTasks).clamp(0.0, 1.0),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
