import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'student_dashboard_service.dart';

/// Authenticated endpoint exposing server-computed learning progress metrics
/// aligned with `student_dashboard_contracts.md`.
class LearningProgressEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<LearningOverviewMetricsDto> getMyMastery(Session session) async {
    return StudentDashboardService.getLearningSummary(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<List<ProgressTrendPointDto>> getProgressTrends(
    Session session,
  ) async {
    return StudentDashboardService.getProgressTrends(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<List<WeakConceptItemDto>> getWeakConcepts(Session session) async {
    return StudentDashboardService.getWeakConcepts(
      session,
      _requireAuthUserId(session),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw DashboardException(
        reason: DashboardErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }
}
