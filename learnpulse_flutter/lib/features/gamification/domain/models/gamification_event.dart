/// Types of confirmed frontend learning activities eligible for XP.
enum GamificationActivityType {
  learningActivity(defaultXp: 25, label: 'Learning Activity'),
  assessmentCompleted(defaultXp: 50, label: 'Assessment Completed'),
  recoveryTaskCompleted(defaultXp: 30, label: 'Recovery Task'),
  materialReviewed(defaultXp: 15, label: 'Material Reviewed');

  const GamificationActivityType({
    required this.defaultXp,
    required this.label,
  });

  final int defaultXp;
  final String label;
}

/// A confirmed learning activity event eligible for gamification rewards.
class GamificationEvent {
  const GamificationEvent({
    required this.eventId,
    required this.type,
    required this.title,
    required this.occurredAt,
    this.xpOverride,
  });

  final String eventId;
  final GamificationActivityType type;
  final String title;
  final DateTime occurredAt;
  final int? xpOverride;

  int get xpAmount => xpOverride ?? type.defaultXp;
}
