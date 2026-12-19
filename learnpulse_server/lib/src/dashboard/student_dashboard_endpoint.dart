import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'dashboard_helpers.dart';
import 'student_dashboard_service.dart';

/// Authenticated endpoint powering the Flutter Student Dashboard.
///
/// Always derives student identity from `session.authenticated.authUserId`.
class StudentDashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<StudentDashboardDto> getDashboard(Session session) async {
    return StudentDashboardService.getDashboard(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<PaginatedActivitiesDto> getRecentActivities(
    Session session, {
    int limit = DashboardHelpers.defaultActivityLimit,
    int offset = 0,
  }) async {
    return StudentDashboardService.getRecentActivities(
      session,
      _requireAuthUserId(session),
      limit: limit,
      offset: offset,
    );
  }

  Future<List<UpcomingAssessmentDto>> getUpcomingAssessments(
    Session session,
  ) async {
    return StudentDashboardService.getUpcomingAssessments(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<LearningOverviewMetricsDto> getLearningSummary(
    Session session,
  ) async {
    return StudentDashboardService.getLearningSummary(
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
