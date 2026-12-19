// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../controllers/gamification_controller.dart';

/// Prominent, responsive gamification summary section for the Student Dashboard.
class StudentGamificationSection extends StatelessWidget {
  const StudentGamificationSection({
    super.key,
    required this.controller,
    required this.onOpenDetails,
  });

  final GamificationController controller;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final profile = controller.profile;
        if (controller.status == GamificationStatus.initial ||
            (controller.status == GamificationStatus.loading &&
                profile == null)) {
          return const Card(
            key: ValueKey('student_gamification_section'),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Text('Loading learning momentum...'),
            ),
          );
        }

        if (profile == null) {
          return const SizedBox.shrink();
        }

        final levelInfo = profile.levelInfo;
        final recentUnlocked = profile.unlockedAchievements.take(2).toList();
        final completedChallenges = profile.weeklyChallenges
            .where((c) => c.isCompleted)
            .length;
        final isDesktop = Breakpoints.isDesktop(context);
        final colorScheme = Theme.of(context).colorScheme;

        return Card(
          key: const ValueKey('student_gamification_section'),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onOpenDetails,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isNarrow = constraints.maxWidth < 520;
                      final titleGroup = Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Icon(
                            Icons.emoji_events_outlined,
                            color: colorScheme.primary,
                          ),
                          Text(
                            'Learning Momentum & Rewards',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xxs,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Prototype / Local Demo',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: colorScheme.onSecondaryContainer,
                                  ),
                            ),
                          ),
                        ],
                      );

                      final actionButton = FilledButton.tonalIcon(
                        key: const ValueKey('view_gamification_button'),
                        onPressed: onOpenDetails,
                        icon: const Icon(Icons.arrow_forward, size: 18),
                        label: const Text('View Gamification'),
                      );

                      if (isNarrow) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            titleGroup,
                            const SizedBox(height: AppSpacing.sm),
                            actionButton,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: titleGroup),
                          const SizedBox(width: AppSpacing.md),
                          actionButton,
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xl,
                    runSpacing: AppSpacing.md,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: isDesktop ? 260 : double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Level ${levelInfo.level}  •  ${profile.totalXp} XP',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            LinearProgressIndicator(
                              value: levelInfo.progress,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${levelInfo.xpRemainingToNextLevel} XP to Level ${levelInfo.level + 1}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      _MetricChip(
                        icon: Icons.local_fire_department_outlined,
                        iconColor: context.lpColors.warning,
                        label: '${profile.currentStreakDays}-day streak',
                        subtitle: 'Best: ${profile.longestStreakDays} days',
                      ),
                      _MetricChip(
                        icon: Icons.military_tech_outlined,
                        iconColor: colorScheme.primary,
                        label:
                            '${profile.unlockedAchievements.length}/${profile.achievements.length} badges',
                        subtitle: recentUnlocked.isEmpty
                            ? 'Complete an activity to unlock'
                            : recentUnlocked.map((a) => a.title).join(', '),
                      ),
                      _MetricChip(
                        icon: Icons.flag_outlined,
                        iconColor: context.lpColors.success,
                        label:
                            '$completedChallenges/${profile.weeklyChallenges.length} challenges',
                        subtitle: 'Weekly targets',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 260),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: iconColor.withValues(alpha: 0.12),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
