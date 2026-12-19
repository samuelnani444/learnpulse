import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../courses/course_service.dart';
import '../generated/protocol.dart';
import '../recovery/recovery_plan_service.dart';
import 'teacher_dashboard_service.dart';

/// Authenticated endpoint providing teacher-scoped dashboard summaries, course
/// analytics, concept bottlenecks, and enrolled student progress views.
class TeacherDashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<TeacherDashboardDto> getDashboardSummary(Session session) async {
    return TeacherDashboardService.getDashboardSummary(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<List<TeacherCourseSummaryDto>> getMyCoursesOverview(
    Session session,
  ) async {
    return CourseService.getTeacherCourses(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<TeacherCourseAnalyticsDto> getCourseAnalytics(
    Session session,
    String courseId,
  ) async {
    return TeacherDashboardService.getCourseAnalytics(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<TeacherConceptAnalyticsDto>> getCourseConceptAnalytics(
    Session session,
    String courseId,
  ) async {
    return TeacherDashboardService.getCourseConceptAnalytics(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<PaginatedTeacherStudentsDto> getCourseStudentProgress(
    Session session,
    String courseId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    return TeacherDashboardService.getCourseStudentProgress(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
      page: page,
      pageSize: pageSize,
    );
  }

  Future<TeacherStudentDetailDto> getStudentCourseProgress(
    Session session,
    String courseId,
    String studentEnrollmentId,
  ) async {
    return TeacherDashboardService.getStudentCourseProgress(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
      _parseUuid(studentEnrollmentId, fieldName: 'Student enrollment ID'),
    );
  }

  Future<TeacherImprovementAnalyticsDto> getCourseImprovementAnalytics(
    Session session,
    String courseId,
  ) async {
    return TeacherDashboardService.getCourseImprovementAnalytics(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<TeacherRecoverySummaryDto> getCourseRecoveryAnalytics(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.getTeacherRecoverySummary(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<TeacherAssessmentAnalyticsDto> getCourseAssessmentAnalytics(
    Session session,
    String courseId,
  ) async {
    return TeacherDashboardService.getCourseAssessmentAnalytics(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<PaginatedActivitiesDto> getRecentCourseActivities(
    Session session,
    String courseId, {
    int limit = 20,
    int offset = 0,
  }) async {
    return TeacherDashboardService.getRecentCourseActivities(
      session,
      _requireAuthUserId(session),
      _parseUuid(courseId, fieldName: 'Course ID'),
      limit: limit,
      offset: offset,
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.withValidation(raw.trim());
    } on FormatException {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
