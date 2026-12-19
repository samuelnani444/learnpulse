/// Represents the student's current XP level and progress toward the next level.
class LevelInfo {
  const LevelInfo({
    required this.level,
    required this.totalXp,
    required this.levelStartXp,
    required this.nextLevelXp,
  });

  final int level;
  final int totalXp;
  final int levelStartXp;
  final int nextLevelXp;

  int get xpIntoLevel => (totalXp - levelStartXp).clamp(0, nextLevelXp - levelStartXp);

  int get xpRequiredForLevel => nextLevelXp - levelStartXp;

  int get xpRemainingToNextLevel => (nextLevelXp - totalXp).clamp(0, nextLevelXp);

  double get progress {
    if (xpRequiredForLevel <= 0) return 1.0;
    return (xpIntoLevel / xpRequiredForLevel).clamp(0.0, 1.0);
  }

  /// Cumulative XP required to reach [level] (1-indexed).
  /// Level 1 = 0 XP, Level 2 = 100 XP, Level 3 = 300 XP, Level 4 = 600 XP, etc.
  static int xpThresholdForLevel(int level) {
    if (level <= 1) return 0;
    return 50 * (level - 1) * level;
  }

  /// Computes [LevelInfo] from [totalXp].
  factory LevelInfo.fromXp(int totalXp) {
    final safeXp = totalXp < 0 ? 0 : totalXp;
    var level = 1;
    while (safeXp >= xpThresholdForLevel(level + 1)) {
      level++;
    }
    return LevelInfo(
      level: level,
      totalXp: safeXp,
      levelStartXp: xpThresholdForLevel(level),
      nextLevelXp: xpThresholdForLevel(level + 1),
    );
  }
}
