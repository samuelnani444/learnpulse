import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'course_service.dart';

/// Authenticated endpoint for teacher course/subject management and student
/// course discovery/viewing.
class CourseEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<TeacherCourseSummaryDto> createCourse(
    Session session,
    CourseRequest request,
  ) async {
    return CourseService.createCourse(
      session,
      _requireAuthUserId(session),
      request,
    );
  }

  Future<TeacherCourseSummaryDto> updateCourse(
    Session session,
    String courseId,
    CourseRequest request,
  ) async {
    return CourseService.updateCourse(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
      request,
    );
  }

  Future<TeacherCourseSummaryDto> publishCourse(
    Session session,
    String courseId,
    bool isPublished,
  ) async {
    return CourseService.setCoursePublished(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
      isPublished,
    );
  }

  Future<SubjectDto> createSubject(
    Session session,
    String courseId,
    SubjectRequest request,
  ) async {
    return CourseService.createSubject(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
      request,
    );
  }

  Future<SubjectDto> updateSubject(
    Session session,
    String subjectId,
    SubjectRequest request,
  ) async {
    return CourseService.updateSubject(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(subjectId, fieldName: 'Subject ID'),
      request,
    );
  }

  Future<List<CourseCatalogItemDto>> listAvailableCourses(
    Session session,
  ) async {
    return CourseService.listAvailableCourses(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<List<EnrolledCourseSummaryDto>> getMyCourses(
    Session session,
  ) async {
    return CourseService.getStudentCourses(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<List<TeacherCourseSummaryDto>> getTeacherCourses(
    Session session,
  ) async {
    return CourseService.getTeacherCourses(
      session,
      _requireAuthUserId(session),
    );
  }

  Future<CourseDetailDto> getCourseDetails(
    Session session,
    String courseId,
  ) async {
    return CourseService.getCourseDetails(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
    );
  }

  Future<List<SubjectDto>> getCourseSubjects(
    Session session,
    String courseId,
  ) async {
    return CourseService.getCourseSubjects(
      session,
      _requireAuthUserId(session),
      CourseService.parseCourseId(courseId),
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
