import '../models/gamification_event.dart';
import '../models/gamification_profile.dart';

/// Repository abstraction for student gamification state.
abstract class GamificationRepository {
  Future<GamificationProfile> getProfile();

  /// Records a confirmed learning activity and returns the updated profile.
  /// Duplicate [GamificationEvent.eventId] values are ignored.
  Future<GamificationProfile> recordActivity(GamificationEvent event);

  Future<GamificationProfile> resetDemoData();

  void dispose() {}
}
