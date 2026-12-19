import '../../domain/models/achievement.dart';
import '../../domain/models/gamification_profile.dart';
import '../../domain/models/weekly_challenge.dart';

/// Prototype/demo fixtures for local student gamification.
class GamificationFixtures {
  GamificationFixtures._();

  static List<Achievement> baseAchievements() {
    return const [
      Achievement(
        id: 'first_learning_activity',
        title: 'First Learning Activity',
        description: 'Complete your first qualifying learning activity.',
        isUnlocked: false,
      ),
      Achievement(
        id: 'first_assessment',
        title: 'First Assessment Completed',
        description: 'Submit your first course assessment.',
        isUnlocked: false,
      ),
      Achievement(
        id: 'streak_3',
        title: '3-Day Streak',
        description: 'Study for 3 consecutive days.',
        isUnlocked: false,
      ),
      Achievement(
        id: 'streak_7',
        title: '7-Day Streak',
        description: 'Maintain a 7-day learning streak.',
        isUnlocked: false,
      ),
      Achievement(
        id: 'activities_10',
        title: '10 Learning Activities',
        description: 'Complete 10 qualifying learning activities.',
        isUnlocked: false,
      ),
      Achievement(
        id: 'xp_500',
        title: '500 XP Earned',
        description: 'Accumulate 500 total XP.',
        isUnlocked: false,
      ),
    ];
  }

  static List<WeeklyChallenge> buildWeeklyChallenges({
    required int weeklyActivitiesCount,
    required int weeklyAssessmentsCount,
    required int currentStreakDays,
    required int weeklyXpEarned,
  }) {
    return [
      WeeklyChallenge(
        id: 'weekly_activities_5',
        title: 'Complete 5 Learning Activities',
        description: 'Finish 5 recovery tasks, materials, or study activities this week.',
        currentProgress: weeklyActivitiesCount.clamp(0, 5),
        targetProgress: 5,
        xpReward: 75,
      ),
      WeeklyChallenge(
        id: 'weekly_assessment_1',
        title: 'Complete 1 Assessment',
        description: 'Submit at least one assessment this week.',
        currentProgress: weeklyAssessmentsCount.clamp(0, 1),
        targetProgress: 1,
        xpReward: 50,
      ),
      WeeklyChallenge(
        id: 'weekly_streak_3',
        title: 'Maintain a 3-Day Streak',
        description: 'Log qualifying study activity on 3 consecutive days.',
        currentProgress: currentStreakDays.clamp(0, 3),
        targetProgress: 3,
        xpReward: 60,
      ),
      WeeklyChallenge(
        id: 'weekly_xp_150',
        title: 'Earn 150 XP This Week',
        description: 'Accumulate 150 XP from confirmed learning activities.',
        currentProgress: weeklyXpEarned.clamp(0, 150),
        targetProgress: 150,
        xpReward: 40,
      ),
    ];
  }

  static GamificationProfile initialDemoProfile({DateTime? now}) {
    final today = now ?? DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);

    final achievements = [
      Achievement(
        id: 'first_learning_activity',
        title: 'First Learning Activity',
        description: 'Complete your first qualifying learning activity.',
        isUnlocked: true,
        unlockedAt: normalizedToday.subtract(const Duration(days: 2)),
      ),
      Achievement(
        id: 'first_assessment',
        title: 'First Assessment Completed',
        description: 'Submit your first course assessment.',
        isUnlocked: true,
        unlockedAt: normalizedToday.subtract(const Duration(days: 1)),
      ),
      const Achievement(
        id: 'streak_3',
        title: '3-Day Streak',
        description: 'Study for 3 consecutive days.',
        isUnlocked: false,
      ),
      const Achievement(
        id: 'streak_7',
        title: '7-Day Streak',
        description: 'Maintain a 7-day learning streak.',
        isUnlocked: false,
      ),
      const Achievement(
        id: 'activities_10',
        title: '10 Learning Activities',
        description: 'Complete 10 qualifying learning activities.',
        isUnlocked: false,
      ),
      const Achievement(
        id: 'xp_500',
        title: '500 XP Earned',
        description: 'Accumulate 500 total XP.',
        isUnlocked: false,
      ),
    ];

    return GamificationProfile(
      totalXp: 175,
      currentStreakDays: 2,
      longestStreakDays: 2,
      lastActivityDate: normalizedToday,
      completedActivitiesCount: 4,
      completedAssessmentsCount: 1,
      weeklyActivitiesCount: 3,
      weeklyAssessmentsCount: 1,
      weeklyXpEarned: 125,
      awardedEventIds: const {
        'demo_activity_1',
        'demo_activity_2',
        'demo_activity_3',
        'demo_assessment_1',
      },
      achievements: achievements,
      weeklyChallenges: buildWeeklyChallenges(
        weeklyActivitiesCount: 3,
        weeklyAssessmentsCount: 1,
        currentStreakDays: 2,
        weeklyXpEarned: 125,
      ),
      isPrototypeDemo: true,
    );
  }

  static GamificationProfile emptyProfile() {
    return GamificationProfile(
      totalXp: 0,
      currentStreakDays: 0,
      longestStreakDays: 0,
      lastActivityDate: null,
      completedActivitiesCount: 0,
      completedAssessmentsCount: 0,
      weeklyActivitiesCount: 0,
      weeklyAssessmentsCount: 0,
      weeklyXpEarned: 0,
      awardedEventIds: const {},
      achievements: baseAchievements(),
      weeklyChallenges: buildWeeklyChallenges(
        weeklyActivitiesCount: 0,
        weeklyAssessmentsCount: 0,
        currentStreakDays: 0,
        weeklyXpEarned: 0,
      ),
      isPrototypeDemo: true,
    );
  }
}
