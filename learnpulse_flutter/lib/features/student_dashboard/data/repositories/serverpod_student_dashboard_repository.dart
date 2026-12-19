import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart' show Client;

import '../../../courses/domain/validators/course_input_validator.dart';
import '../../domain/models/assessment_preview.dart';
import '../../domain/models/course_summary.dart';
import '../../domain/models/learning_activity.dart';
import '../../domain/models/mastery_overview.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_dashboard_error.dart';
import '../../domain/models/student_profile.dart';
import '../../domain/repositories/student_dashboard_repository.dart';
import '../mappers/student_dashboard_dto_mapper.dart';
import '../mappers/student_dashboard_error_mapper.dart';

/// Production [StudentDashboardRepository] backed by generated Serverpod
/// `studentDashboard`, `learningProgress`, `course`, and `studentProfile` RPCs.
///
/// Never falls back to mock data on API failure.
class ServerpodStudentDashboardRepository
    implements StudentDashboardRepository {
  ServerpodStudentDashboardRepository(
    this.client, {
    this.onUnauthorized,
    this.userIdProvider,
    this.emailProvider,
  });

  static const int minActivityLimit = 1;
  static const int maxActivityLimit = 50;

  final Client client;
  final FutureOr<void> Function()? onUnauthorized;
  final String? Function()? userIdProvider;
  final String? Function()? emailProvider;

  @override
  Future<StudentDashboardData> getDashboard() {
    return _guard(() async {
      final dto = await client.studentDashboard.getDashboard();
      return StudentDashboardDtoMapper.fromDashboardDto(
        dto,
        userId: userIdProvider?.call() ?? '',
        email: emailProvider?.call() ?? '',
      );
    });
  }

  @override
  Future<PaginatedLearningActivities> getRecentActivities({
    int limit = StudentDashboardDtoMapper.defaultActivityPageSize,
    int offset = 0,
  }) {
    return _guard(() async {
      if (limit < minActivityLimit || limit > maxActivityLimit) {
        throw const StudentDashboardRepositoryException(
          kind: DashboardFailureKind.invalidInput,
          userMessage:
              'Activity page size must be between $minActivityLimit and $maxActivityLimit.',
        );
      }
      if (offset < 0) {
        throw const StudentDashboardRepositoryException(
          kind: DashboardFailureKind.invalidInput,
          userMessage: 'Activity offset must be non-negative.',
        );
      }

      final page = await client.studentDashboard.getRecentActivities(
        limit: limit,
        offset: offset,
      );
      return StudentDashboardDtoMapper.fromPaginatedActivitiesDto(page);
    });
  }

  @override
  Future<List<UpcomingAssessmentItem>> getUpcomingAssessments() {
    return _guard(() async {
      final items = await client.studentDashboard.getUpcomingAssessments();
      return items
          .map(StudentDashboardDtoMapper.fromUpcomingAssessmentDto)
          .toList();
    });
  }

  @override
  Future<LearningOverviewMetrics> getLearningSummary() {
    return _guard(() async {
      final summary = await client.studentDashboard.getLearningSummary();
      return StudentDashboardDtoMapper.fromOverviewMetricsDto(summary);
    });
  }

  @override
  Future<StudentProfileSummary> getMyProfile() {
    return _guard(() async {
      final profile = await client.studentProfile.getMyProfile();
      return StudentDashboardDtoMapper.fromProfileDto(
        profile,
        userId: userIdProvider?.call() ?? '',
        email: emailProvider?.call() ?? '',
      );
    });
  }

  @override
  Future<List<EnrolledCourseSummary>> getMyCourses() {
    return _guard(() async {
      final courses = await client.course.getMyCourses();
      return courses
          .map(StudentDashboardDtoMapper.fromEnrolledCourseDto)
          .toList();
    });
  }

  @override
  Future<CourseDetailSummary> getCourseDetails(String courseId) {
    return _guard(() async {
      final uuidError = CourseInputValidator.validateUuid(
        courseId,
        fieldName: 'Course ID',
      );
      if (uuidError != null) {
        throw StudentDashboardRepositoryException(
          kind: DashboardFailureKind.invalidInput,
          userMessage: uuidError,
        );
      }
      final detail = await client.course.getCourseDetails(
        courseId.trim().toLowerCase(),
      );
      return StudentDashboardDtoMapper.fromCourseDetailDto(detail);
    });
  }

  @override
  Future<LearningOverviewMetrics> getMyMastery() {
    return _guard(() async {
      final mastery = await client.learningProgress.getMyMastery();
      return StudentDashboardDtoMapper.fromOverviewMetricsDto(mastery);
    });
  }

  @override
  Future<List<ProgressTrendPoint>> getProgressTrends() {
    return _guard(() async {
      final points = await client.learningProgress.getProgressTrends();
      return points
          .map(StudentDashboardDtoMapper.fromProgressTrendDto)
          .toList();
    });
  }

  @override
  Future<List<WeakConceptItem>> getWeakConcepts() {
    return _guard(() async {
      final weak = await client.learningProgress.getWeakConcepts();
      return weak.map(StudentDashboardDtoMapper.fromWeakConceptDto).toList();
    });
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error) {
      final mapped = StudentDashboardErrorMapper.map(error);
      if (mapped.isUnauthorized && onUnauthorized != null) {
        await onUnauthorized!();
      }
      throw mapped;
    }
  }
}
