import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'course_service.dart';
import 'enrollment_service.dart';

/// Authenticated endpoint for student self-enrollment in published courses.
class EnrollmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<EnrollmentDto> enrollInCourse(
    Session session,
    String courseId,
  ) async {
    return EnrollmentService.enrollInCourse(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
    );
  }

  Future<EnrollmentDto> withdrawFromCourse(
    Session session,
    String courseId,
  ) async {
    return EnrollmentService.withdrawFromCourse(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
    );
  }

  Future<List<EnrollmentDto>> getMyEnrollments(
    Session session,
  ) async {
    return EnrollmentService.getMyEnrollments(
      session,
      _requireAuthUserId(session),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw CourseException(
        reason: CourseErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }
}
