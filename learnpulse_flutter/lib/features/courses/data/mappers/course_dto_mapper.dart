import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;
import 'package:learnpulse_client/learnpulse_client.dart'
    as client_dto
    show MasteryBand;

import '../../../../core/theme/app_colors.dart';
import '../../domain/models/course_models.dart';

/// Maps generated Serverpod Course & Enrollment DTOs to pure domain models and
/// converts domain form inputs to Serverpod request DTOs.
abstract final class CourseDtoMapper {
  static CourseCatalogItem fromCatalogDto(CourseCatalogItemDto dto) {
    return CourseCatalogItem(
      courseId: dto.courseId,
      code: dto.code,
      title: dto.title,
      description: dto.description,
      instructorName: dto.instructorName,
      subjectCount: dto.subjectCount,
      isEnrolled: dto.isEnrolled,
    );
  }

  static CourseMasterySnapshot fromEnrolledSummaryDto(
    EnrolledCourseSummaryDto dto,
  ) {
    return CourseMasterySnapshot(
      courseId: dto.courseId,
      code: dto.code,
      title: dto.title,
      instructorName: dto.instructorName,
      completionPercent: dto.completionPercent,
      averageMasteryPercent: dto.averageMasteryPercent,
      masteryBand: fromClientMasteryBand(dto.masteryBand),
      totalConcepts: dto.totalConcepts,
      masteredConcepts: dto.masteredConcepts,
      upcomingAssessmentCount: dto.upcomingAssessmentCount,
    );
  }

  static CourseDetails fromCourseDetailDto(CourseDetailDto dto) {
    return CourseDetails(
      summary: fromEnrolledSummaryDto(dto.course),
      description: dto.description,
      conceptHighlights: List.unmodifiable(dto.conceptHighlights),
      recentMilestone: dto.recentMilestone,
      activeRecoveryTaskCount: dto.activeRecoveryTaskCount,
    );
  }

  static CourseSubjectItem fromSubjectDto(SubjectDto dto) {
    return CourseSubjectItem(
      subjectId: dto.subjectId,
      courseId: dto.courseId,
      code: dto.code,
      title: dto.title,
      description: dto.description,
      sortOrder: dto.sortOrder,
      createdAt: dto.createdAt,
      updatedAt: dto.updatedAt,
    );
  }

  static CourseEnrollmentRecord fromEnrollmentDto(EnrollmentDto dto) {
    return CourseEnrollmentRecord(
      courseId: dto.courseId,
      courseCode: dto.courseCode,
      courseTitle: dto.courseTitle,
      instructorName: dto.instructorName,
      status: switch (dto.status) {
        EnrollmentStatus.active => CourseEnrollmentState.active,
        EnrollmentStatus.withdrawn => CourseEnrollmentState.withdrawn,
      },
      enrolledAt: dto.enrolledAt,
      updatedAt: dto.updatedAt,
    );
  }

  static TeacherCourseItem fromTeacherCourseDto(TeacherCourseSummaryDto dto) {
    return TeacherCourseItem(
      courseId: dto.courseId,
      code: dto.code,
      title: dto.title,
      description: dto.description,
      instructorName: dto.instructorName,
      isPublished: dto.isPublished,
      subjectCount: dto.subjectCount,
      activeEnrollmentCount: dto.activeEnrollmentCount,
      createdAt: dto.createdAt,
      updatedAt: dto.updatedAt,
    );
  }

  static CourseRequest toCourseRequest(CourseFormInput input) {
    return CourseRequest(
      code: input.code,
      title: input.title,
      description: input.description,
      instructorDisplayName: input.instructorDisplayName,
    );
  }

  static SubjectRequest toSubjectRequest(SubjectFormInput input) {
    return SubjectRequest(
      code: input.code,
      title: input.title,
      description: input.description,
      sortOrder: input.sortOrder,
    );
  }

  static MasteryBand fromClientMasteryBand(client_dto.MasteryBand band) {
    return switch (band) {
      client_dto.MasteryBand.unassessed => MasteryBand.unassessed,
      client_dto.MasteryBand.critical => MasteryBand.critical,
      client_dto.MasteryBand.developing => MasteryBand.developing,
      client_dto.MasteryBand.proficient => MasteryBand.proficient,
      client_dto.MasteryBand.mastered => MasteryBand.mastered,
    };
  }
}
