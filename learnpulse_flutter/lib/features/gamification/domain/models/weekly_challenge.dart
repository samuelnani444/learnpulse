/// Represents a predefined weekly gamification challenge.
class WeeklyChallenge {
  const WeeklyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.currentProgress,
    required this.targetProgress,
    required this.xpReward,
  });

  final String id;
  final String title;
  final String description;
  final int currentProgress;
  final int targetProgress;
  final int xpReward;

  bool get isCompleted => currentProgress >= targetProgress;

  double get progressRatio {
    if (targetProgress <= 0) return 1.0;
    return (currentProgress / targetProgress).clamp(0.0, 1.0);
  }
}
