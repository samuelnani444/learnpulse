import 'package:learnpulse_client/learnpulse_client.dart' as dto;

import '../../../../core/theme/app_colors.dart';
import '../../domain/models/assessment_preview.dart';
import '../../domain/models/course_summary.dart';
import '../../domain/models/learning_activity.dart';
import '../../domain/models/mastery_overview.dart';
import '../../domain/models/recommended_activity.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_profile.dart';

/// Pure static mappers converting generated Serverpod Student Dashboard DTOs
/// into frontend domain models.
abstract final class StudentDashboardDtoMapper {
  static const int defaultActivityPageSize = 10;

  static StudentDashboardData fromDashboardDto(
    dto.StudentDashboardDto payload, {
    String userId = '',
    String email = '',
    int activityPageSize = defaultActivityPageSize,
  }) {
    final activities = payload.recentActivities.map(fromActivityDto).toList();
    return StudentDashboardData(
      profile: fromProfileDto(
        payload.profile,
        userId: userId,
        email: email,
      ),
      overview: fromOverviewMetricsDto(payload.overview),
      enrolledCourses: payload.enrolledCourses
          .map(fromEnrolledCourseDto)
          .toList(),
      upcomingAssessments: payload.upcomingAssessments
          .map(fromUpcomingAssessmentDto)
          .toList(),
      recentActivities: activities,
      weakConcepts: payload.weakConcepts.map(fromWeakConceptDto).toList(),
      recommendations: payload.recommendations
          .map(fromRecommendedActivityDto)
          .toList(),
      progressTrends: payload.progressTrends.map(fromProgressTrendDto).toList(),
      isDevelopmentFixture: false,
      hasMoreRecentActivities: activities.length >= activityPageSize,
    );
  }

  static StudentProfileSummary fromProfileDto(
    dto.StudentProfileDto? profile, {
    String userId = '',
    String email = '',
  }) {
    if (profile == null) {
      final fallbackName = email.trim().contains('@')
          ? email.trim().split('@').first
          : 'Student';
      return StudentProfileSummary(
        userId: userId,
        displayName: fallbackName,
        email: email,
        academicTrack: 'Enrolled Student',
        termLabel: '',
      );
    }

    final program = profile.program?.trim() ?? '';
    final institution = profile.institution?.trim() ?? '';
    final academicTrack = program.isNotEmpty
        ? program
        : (institution.isNotEmpty ? institution : 'Enrolled Student');
    final termLabel = profile.yearOfStudy != null
        ? 'Year ${profile.yearOfStudy}'
        : institution;

    return StudentProfileSummary(
      userId: userId,
      displayName: profile.displayName,
      email: email,
      academicTrack: academicTrack,
      termLabel: termLabel,
    );
  }

  static EnrolledCourseSummary fromEnrolledCourseDto(
    dto.EnrolledCourseSummaryDto course,
  ) {
    return EnrolledCourseSummary(
      courseId: course.courseId,
      code: course.code,
      title: course.title,
      instructorName: course.instructorName,
      completionPercent: course.completionPercent,
      averageMasteryPercent: course.averageMasteryPercent,
      masteryBand: fromClientMasteryBand(course.masteryBand),
      totalConcepts: course.totalConcepts,
      masteredConcepts: course.masteredConcepts,
      upcomingAssessmentCount: course.upcomingAssessmentCount,
    );
  }

  static CourseDetailSummary fromCourseDetailDto(dto.CourseDetailDto detail) {
    return CourseDetailSummary(
      course: fromEnrolledCourseDto(detail.course),
      description: detail.description,
      conceptHighlights: List.unmodifiable(detail.conceptHighlights),
      recentMilestone: detail.recentMilestone,
      activeRecoveryTaskCount: detail.activeRecoveryTaskCount,
    );
  }

  static LearningOverviewMetrics fromOverviewMetricsDto(
    dto.LearningOverviewMetricsDto overview,
  ) {
    final mappedDistribution = <MasteryBand, int>{
      for (final band in MasteryBand.values)
        band: overview.bandDistribution[band.name] ?? 0,
    };

    return LearningOverviewMetrics(
      enrolledCoursesCount: overview.enrolledCoursesCount,
      overallProgressPercent: overview.overallProgressPercent,
      averageMasteryPercent: overview.averageMasteryPercent,
      overallBand: fromClientMasteryBand(overview.overallBand),
      masteryDeltaPercent: overview.masteryDeltaPercent,
      bandDistribution: mappedDistribution,
    );
  }

  static UpcomingAssessmentItem fromUpcomingAssessmentDto(
    dto.UpcomingAssessmentDto assessment,
  ) {
    return UpcomingAssessmentItem(
      assessmentId: assessment.assessmentId,
      title: assessment.title,
      courseId: assessment.courseId,
      courseCode: assessment.courseCode,
      courseTitle: assessment.courseTitle,
      dueAt: assessment.dueAt,
      status: switch (assessment.status) {
        dto.AssessmentScheduleStatus.scheduled =>
          AssessmentScheduleStatus.scheduled,
        dto.AssessmentScheduleStatus.dueSoon =>
          AssessmentScheduleStatus.dueSoon,
        dto.AssessmentScheduleStatus.inProgress =>
          AssessmentScheduleStatus.inProgress,
        dto.AssessmentScheduleStatus.completed =>
          AssessmentScheduleStatus.completed,
      },
      questionCount: assessment.questionCount,
      estimatedMinutes: assessment.estimatedMinutes,
    );
  }

  static LearningActivityItem fromActivityDto(dto.LearningActivityDto item) {
    return LearningActivityItem(
      id: item.id,
      type: switch (item.type) {
        dto.LearningActivityType.assessmentCompleted =>
          LearningActivityType.assessmentCompleted,
        dto.LearningActivityType.lessonReviewed =>
          LearningActivityType.lessonReviewed,
        dto.LearningActivityType.masteryImproved =>
          LearningActivityType.masteryImproved,
        dto.LearningActivityType.recoveryTaskCompleted =>
          LearningActivityType.recoveryTaskCompleted,
      },
      title: item.title,
      courseCode: item.courseCode,
      occurredAt: item.occurredAt,
      outcomeSummary: item.outcomeSummary,
    );
  }

  static PaginatedLearningActivities fromPaginatedActivitiesDto(
    dto.PaginatedActivitiesDto page,
  ) {
    return PaginatedLearningActivities(
      items: page.items.map(fromActivityDto).toList(),
      limit: page.limit,
      offset: page.offset,
      totalCount: page.totalCount,
      hasMore: page.hasMore,
    );
  }

  static ProgressTrendPoint fromProgressTrendDto(
    dto.ProgressTrendPointDto point,
  ) {
    return ProgressTrendPoint(
      label: point.label,
      recordedAt: point.recordedAt,
      masteryPercent: point.masteryPercent,
      completionPercent: point.completionPercent,
    );
  }

  static WeakConceptItem fromWeakConceptDto(dto.WeakConceptItemDto item) {
    return WeakConceptItem(
      conceptId: item.conceptId,
      title: item.title,
      courseId: item.courseId,
      courseCode: item.courseCode,
      masteryPercent: item.masteryPercent,
      confidencePercent: item.confidencePercent,
      band: fromClientMasteryBand(item.band),
      suggestedAction: item.suggestedAction,
      targetRouteHint: item.targetRouteHint,
    );
  }

  static RecommendedActivityItem fromRecommendedActivityDto(
    dto.RecommendedActivityDto item,
  ) {
    return RecommendedActivityItem(
      id: item.id,
      title: item.title,
      conceptName: item.conceptName,
      courseCode: item.courseCode,
      kind: switch (item.kind) {
        dto.RecommendedActivityKind.practiceQuiz =>
          RecommendedActivityKind.practiceQuiz,
        dto.RecommendedActivityKind.conceptReview =>
          RecommendedActivityKind.conceptReview,
        dto.RecommendedActivityKind.prerequisiteRecovery =>
          RecommendedActivityKind.prerequisiteRecovery,
      },
      priority: switch (item.priority) {
        dto.RecommendationPriority.high => RecommendationPriority.high,
        dto.RecommendationPriority.medium => RecommendationPriority.medium,
        dto.RecommendationPriority.routine => RecommendationPriority.routine,
      },
      estimatedMinutes: item.estimatedMinutes,
      rationale: item.rationale,
      actionLabel: item.actionLabel,
    );
  }

  static MasteryBand fromClientMasteryBand(dto.MasteryBand band) {
    return switch (band) {
      dto.MasteryBand.unassessed => MasteryBand.unassessed,
      dto.MasteryBand.critical => MasteryBand.critical,
      dto.MasteryBand.developing => MasteryBand.developing,
      dto.MasteryBand.proficient => MasteryBand.proficient,
      dto.MasteryBand.mastered => MasteryBand.mastered,
    };
  }
}
