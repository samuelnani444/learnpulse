import 'achievement.dart';
import 'level_info.dart';
import 'weekly_challenge.dart';

/// Complete local gamification state for a student.
class GamificationProfile {
  const GamificationProfile({
    required this.totalXp,
    required this.currentStreakDays,
    required this.longestStreakDays,
    required this.lastActivityDate,
    required this.completedActivitiesCount,
    required this.completedAssessmentsCount,
    required this.weeklyActivitiesCount,
    required this.weeklyAssessmentsCount,
    required this.weeklyXpEarned,
    required this.awardedEventIds,
    required this.achievements,
    required this.weeklyChallenges,
    this.isPrototypeDemo = true,
  });

  final int totalXp;
  final int currentStreakDays;
  final int longestStreakDays;
  final DateTime? lastActivityDate;
  final int completedActivitiesCount;
  final int completedAssessmentsCount;
  final int weeklyActivitiesCount;
  final int weeklyAssessmentsCount;
  final int weeklyXpEarned;
  final Set<String> awardedEventIds;
  final List<Achievement> achievements;
  final List<WeeklyChallenge> weeklyChallenges;
  final bool isPrototypeDemo;

  LevelInfo get levelInfo => LevelInfo.fromXp(totalXp);

  List<Achievement> get unlockedAchievements =>
      achievements.where((a) => a.isUnlocked).toList(growable: false);

  GamificationProfile copyWith({
    int? totalXp,
    int? currentStreakDays,
    int? longestStreakDays,
    DateTime? lastActivityDate,
    bool clearLastActivityDate = false,
    int? completedActivitiesCount,
    int? completedAssessmentsCount,
    int? weeklyActivitiesCount,
    int? weeklyAssessmentsCount,
    int? weeklyXpEarned,
    Set<String>? awardedEventIds,
    List<Achievement>? achievements,
    List<WeeklyChallenge>? weeklyChallenges,
    bool? isPrototypeDemo,
  }) {
    return GamificationProfile(
      totalXp: totalXp ?? this.totalXp,
      currentStreakDays: currentStreakDays ?? this.currentStreakDays,
      longestStreakDays: longestStreakDays ?? this.longestStreakDays,
      lastActivityDate: clearLastActivityDate
          ? null
          : (lastActivityDate ?? this.lastActivityDate),
      completedActivitiesCount:
          completedActivitiesCount ?? this.completedActivitiesCount,
      completedAssessmentsCount:
          completedAssessmentsCount ?? this.completedAssessmentsCount,
      weeklyActivitiesCount:
          weeklyActivitiesCount ?? this.weeklyActivitiesCount,
      weeklyAssessmentsCount:
          weeklyAssessmentsCount ?? this.weeklyAssessmentsCount,
      weeklyXpEarned: weeklyXpEarned ?? this.weeklyXpEarned,
      awardedEventIds: awardedEventIds ?? this.awardedEventIds,
      achievements: achievements ?? this.achievements,
      weeklyChallenges: weeklyChallenges ?? this.weeklyChallenges,
      isPrototypeDemo: isPrototypeDemo ?? this.isPrototypeDemo,
    );
  }
}
