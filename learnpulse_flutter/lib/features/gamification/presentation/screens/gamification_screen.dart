// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../controllers/gamification_controller.dart';

/// Dedicated responsive Gamification screen for students.
class GamificationScreen extends StatelessWidget {
  const GamificationScreen({
    super.key,
    required this.controller,
  });

  final GamificationController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          key: const ValueKey('gamification_back_button'),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Learning Momentum & Badges'),
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (controller.status == GamificationStatus.initial ||
              (controller.status == GamificationStatus.loading &&
                  controller.profile == null)) {
            return const LoadingStateView(
              message: 'Loading your gamification progress...',
            );
          }

          if (controller.status == GamificationStatus.error &&
              controller.profile == null) {
            return ErrorStateView(
              title: 'Could not load gamification',
              message:
                  controller.errorMessage ?? 'Unable to load local progress.',
              onRetry: controller.load,
            );
          }

          final profile = controller.profile!;
          final levelInfo = profile.levelInfo;
          final isDesktop = Breakpoints.isDesktop(context);
          final isTablet = Breakpoints.isTablet(context);
          final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);

          return SingleChildScrollView(
            child: PageContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const StatusBanner(
                    title: 'Prototype / Local Demo Gamification',
                    message:
                        'XP, streaks, badges, and weekly challenges are stored locally on this device and are independent of server-verified academic mastery.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Level ${levelInfo.level}',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '${profile.totalXp} Total XP  •  ${levelInfo.xpRemainingToNextLevel} XP needed for Level ${levelInfo.level + 1}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          LinearProgressIndicator(
                            value: levelInfo.progress,
                            minHeight: 10,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Wrap(
                            spacing: AppSpacing.xl,
                            runSpacing: AppSpacing.sm,
                            children: [
                              Text(
                                'Current Streak: ${profile.currentStreakDays} days',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                'Longest Streak: ${profile.longestStreakDays} days',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                'Activities Completed: ${profile.completedActivitiesCount}',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Weekly Challenges',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...profile.weeklyChallenges.map(
                    (challenge) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    challenge.isCompleted
                                        ? Icons.check_circle
                                        : Icons.flag_outlined,
                                    color: challenge.isCompleted
                                        ? context.lpColors.success
                                        : Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Text(
                                      challenge.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  Text(
                                    '+${challenge.xpReward} XP',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium,
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                challenge.description,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              LinearProgressIndicator(
                                value: challenge.progressRatio,
                                minHeight: 6,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                '${challenge.currentProgress} / ${challenge.targetProgress}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Achievements (${profile.unlockedAchievements.length}/${profile.achievements.length})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: profile.achievements.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      mainAxisExtent: 132,
                    ),
                    itemBuilder: (context, index) {
                      final badge = profile.achievements[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: badge.isUnlocked
                                    ? context.lpColors.success.withValues(alpha: 0.15)
                                    : Theme.of(
                                        context,
                                      ).colorScheme.surfaceContainerHighest,
                                child: Icon(
                                  badge.isUnlocked
                                      ? Icons.workspace_premium
                                      : Icons.lock_outline,
                                  color: badge.isUnlocked
                                      ? context.lpColors.success
                                      : Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      badge.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    const SizedBox(height: AppSpacing.xxs),
                                    Text(
                                      badge.description,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
