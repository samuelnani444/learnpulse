import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'course_service.dart';

/// Backend service managing open student enrollments in published courses.
abstract final class EnrollmentService {
  /// Enrolls [studentAuthUserId] in a published course.
  ///
  /// Prevents duplicate active enrollments at both service and DB unique-index
  /// levels. Re-enrolling after a withdrawal reactivates the existing row.
  static Future<EnrollmentDto> enrollInCourse(
    Session session,
    UuidValue studentAuthUserId,
    UuidValue courseId,
  ) async {
    return session.db.transaction((tx) async {
      await CourseService.requireStudent(
        session,
        studentAuthUserId,
        transaction: tx,
      );

      final course = await Course.db.findById(
        session,
        courseId,
        transaction: tx,
      );
      if (course == null) {
        throw CourseException(
          reason: CourseErrorReason.notFound,
          message: 'Course not found.',
        );
      }
      if (!course.isPublished) {
        throw CourseException(
          reason: CourseErrorReason.unpublished,
          message: 'Cannot enroll in an unpublished course.',
        );
      }

      final existing = await CourseEnrollment.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(courseId) &
            t.studentAuthUserId.equals(studentAuthUserId),
        transaction: tx,
      );

      final now = DateTime.now().toUtc();
      final CourseEnrollment saved;
      if (existing != null) {
        if (existing.status == EnrollmentStatus.active) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message: 'You are already enrolled in this course.',
          );
        }
        saved = await CourseEnrollment.db.updateRow(
          session,
          existing.copyWith(
            status: EnrollmentStatus.active,
            enrolledAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } else {
        try {
          saved = await CourseEnrollment.db.insertRow(
            session,
            CourseEnrollment(
              courseId: courseId,
              studentAuthUserId: studentAuthUserId,
              status: EnrollmentStatus.active,
              enrolledAt: now,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } on DatabaseQueryException catch (e) {
          if (e.code == PgErrorCode.uniqueViolation) {
            throw CourseException(
              reason: CourseErrorReason.alreadyExists,
              message: 'You are already enrolled in this course.',
            );
          }
          rethrow;
        }
      }

      return _toDto(saved, course);
    });
  }

  /// Marks an active enrollment as withdrawn while preserving enrollment history.
  static Future<EnrollmentDto> withdrawFromCourse(
    Session session,
    UuidValue studentAuthUserId,
    UuidValue courseId,
  ) async {
    return session.db.transaction((tx) async {
      await CourseService.requireStudent(
        session,
        studentAuthUserId,
        transaction: tx,
      );

      final existing = await CourseEnrollment.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(courseId) &
            t.studentAuthUserId.equals(studentAuthUserId),
        transaction: tx,
      );
      if (existing == null) {
        throw CourseException(
          reason: CourseErrorReason.notFound,
          message: 'Enrollment not found for this course.',
        );
      }
      if (existing.status == EnrollmentStatus.withdrawn) {
        throw CourseException(
          reason: CourseErrorReason.invalidState,
          message: 'You have already withdrawn from this course.',
        );
      }

      final updated = await CourseEnrollment.db.updateRow(
        session,
        existing.copyWith(
          status: EnrollmentStatus.withdrawn,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      final course = await Course.db.findById(
        session,
        courseId,
        transaction: tx,
      );
      if (course == null) {
        throw CourseException(
          reason: CourseErrorReason.notFound,
          message: 'Course not found.',
        );
      }
      return _toDto(updated, course);
    });
  }

  /// Returns all enrollments belonging to [studentAuthUserId].
  static Future<List<EnrollmentDto>> getMyEnrollments(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await CourseService.requireStudent(session, studentAuthUserId);

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) => t.studentAuthUserId.equals(studentAuthUserId),
      orderBy: (t) => t.updatedAt.desc(),
    );
    if (enrollments.isEmpty) return [];

    final courseIds = enrollments.map((e) => e.courseId).toSet();
    final courses = await Course.db.find(
      session,
      where: (t) => t.id.inSet(courseIds),
    );
    final courseById = {for (final c in courses) c.id!: c};

    final results = <EnrollmentDto>[];
    for (final enrollment in enrollments) {
      final course = courseById[enrollment.courseId];
      if (course == null) continue;
      results.add(_toDto(enrollment, course));
    }
    return results;
  }

  static EnrollmentDto _toDto(CourseEnrollment enrollment, Course course) {
    return EnrollmentDto(
      courseId: course.id!.toString(),
      courseCode: course.code,
      courseTitle: course.title,
      instructorName: course.instructorDisplayName,
      status: enrollment.status,
      enrolledAt: enrollment.enrolledAt,
      updatedAt: enrollment.updatedAt,
    );
  }
}
