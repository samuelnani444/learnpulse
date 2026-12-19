import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Machine-readable category for errors surfaced by [CoursesRepository].
enum CourseFailureKind {
  invalidInput,
  notFound,
  alreadyExists,
  forbidden,
  unpublished,
  invalidState,
  unauthorized,
  network,
  unexpected,
}

/// Domain exception returned by [CoursesRepository] implementations so UI and
/// controllers never depend on Serverpod transport or generated exception types.
class CourseRepositoryException implements Exception {
  const CourseRepositoryException({
    required this.kind,
    required this.userMessage,
  });

  final CourseFailureKind kind;
  final String userMessage;

  bool get isUnauthorized => kind == CourseFailureKind.unauthorized;
  bool get isForbidden => kind == CourseFailureKind.forbidden;
  bool get isDuplicate => kind == CourseFailureKind.alreadyExists;
  bool get isNotFound => kind == CourseFailureKind.notFound;
  bool get isUnpublished => kind == CourseFailureKind.unpublished;
  bool get isInvalidInput => kind == CourseFailureKind.invalidInput;

  @override
  String toString() => 'CourseRepositoryException($kind): $userMessage';
}

/// Enrollment lifecycle state matching backend `EnrollmentStatus`.
enum CourseEnrollmentState {
  active,
  withdrawn,
}

/// Published course catalog item available for student discovery/enrollment.
@immutable
class CourseCatalogItem {
  const CourseCatalogItem({
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.instructorName,
    required this.subjectCount,
    required this.isEnrolled,
  });

  final String courseId;
  final String code;
  final String title;
  final String? description;
  final String instructorName;
  final int subjectCount;
  final bool isEnrolled;

  CourseCatalogItem copyWith({
    bool? isEnrolled,
    int? subjectCount,
    String? title,
    String? description,
    String? instructorName,
  }) {
    return CourseCatalogItem(
      courseId: courseId,
      code: code,
      title: title ?? this.title,
      description: description ?? this.description,
      instructorName: instructorName ?? this.instructorName,
      subjectCount: subjectCount ?? this.subjectCount,
      isEnrolled: isEnrolled ?? this.isEnrolled,
    );
  }
}

/// Enrolled course summary with progress and mastery evidence.
@immutable
class CourseMasterySnapshot {
  const CourseMasterySnapshot({
    required this.courseId,
    required this.code,
    required this.title,
    required this.instructorName,
    required this.completionPercent,
    required this.averageMasteryPercent,
    required this.masteryBand,
    required this.totalConcepts,
    required this.masteredConcepts,
    required this.upcomingAssessmentCount,
  });

  final String courseId;
  final String code;
  final String title;
  final String instructorName;
  final double completionPercent;
  final double averageMasteryPercent;
  final MasteryBand masteryBand;
  final int totalConcepts;
  final int masteredConcepts;
  final int upcomingAssessmentCount;
}

/// Detailed course breakdown returned by `course.getCourseDetails(courseId)`.
@immutable
class CourseDetails {
  const CourseDetails({
    required this.summary,
    required this.description,
    required this.conceptHighlights,
    required this.recentMilestone,
    required this.activeRecoveryTaskCount,
  });

  final CourseMasterySnapshot summary;
  final String description;
  final List<String> conceptHighlights;
  final String recentMilestone;
  final int activeRecoveryTaskCount;
}

/// Subject belonging to a course.
@immutable
class CourseSubjectItem {
  const CourseSubjectItem({
    required this.subjectId,
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final String subjectId;
  final String courseId;
  final String code;
  final String title;
  final String? description;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
}

/// Student enrollment history record returned by `enrollment.*` endpoints.
@immutable
class CourseEnrollmentRecord {
  const CourseEnrollmentRecord({
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.instructorName,
    required this.status,
    required this.enrolledAt,
    required this.updatedAt,
  });

  final String courseId;
  final String courseCode;
  final String courseTitle;
  final String instructorName;
  final CourseEnrollmentState status;
  final DateTime enrolledAt;
  final DateTime updatedAt;

  bool get isActive => status == CourseEnrollmentState.active;
}

/// Teacher-owned course management summary returned by `course.*` teacher RPCs.
@immutable
class TeacherCourseItem {
  const TeacherCourseItem({
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.instructorName,
    required this.isPublished,
    required this.subjectCount,
    required this.activeEnrollmentCount,
    required this.createdAt,
    required this.updatedAt,
  });

  final String courseId;
  final String code;
  final String title;
  final String? description;
  final String instructorName;
  final bool isPublished;
  final int subjectCount;
  final int activeEnrollmentCount;
  final DateTime createdAt;
  final DateTime updatedAt;
}

/// Validated payload for creating or updating a teacher course.
@immutable
class CourseFormInput {
  const CourseFormInput({
    required this.code,
    required this.title,
    this.description,
    this.instructorDisplayName,
  });

  final String code;
  final String title;
  final String? description;
  final String? instructorDisplayName;
}

/// Validated payload for creating or updating a subject within a course.
@immutable
class SubjectFormInput {
  const SubjectFormInput({
    required this.code,
    required this.title,
    this.description,
    this.sortOrder = 0,
  });

  final String code;
  final String title;
  final String? description;
  final int sortOrder;
}
