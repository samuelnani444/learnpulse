import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart' hide MasteryBand;

import '../../domain/models/course_models.dart';
import '../../domain/repositories/courses_repository.dart';
import '../../domain/validators/course_input_validator.dart';
import '../mappers/course_dto_mapper.dart';
import '../mappers/course_error_mapper.dart';

/// Production [CoursesRepository] backed by generated Serverpod `course` and
/// `enrollment` RPC endpoints.
///
/// Never falls back to mock data on API failure.
class ServerpodCoursesRepository implements CoursesRepository {
  ServerpodCoursesRepository(
    this.client, {
    this.onUnauthorized,
  });

  final Client client;
  final FutureOr<void> Function()? onUnauthorized;

  @override
  bool get isDevelopmentFixture => false;

  @override
  Future<List<CourseCatalogItem>> listAvailableCourses() {
    return _guard(() async {
      final items = await client.course.listAvailableCourses();
      return items.map(CourseDtoMapper.fromCatalogDto).toList();
    });
  }

  @override
  Future<List<CourseMasterySnapshot>> getMyCourses() {
    return _guard(() async {
      final courses = await client.course.getMyCourses();
      return courses.map(CourseDtoMapper.fromEnrolledSummaryDto).toList();
    });
  }

  @override
  Future<CourseDetails> getCourseDetails(String courseId) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final dto = await client.course.getCourseDetails(validatedId);
      return CourseDtoMapper.fromCourseDetailDto(dto);
    });
  }

  @override
  Future<List<CourseSubjectItem>> getCourseSubjects(String courseId) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final subjects = await client.course.getCourseSubjects(validatedId);
      return subjects.map(CourseDtoMapper.fromSubjectDto).toList();
    });
  }

  @override
  Future<CourseEnrollmentRecord> enrollInCourse(String courseId) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final enrollment = await client.enrollment.enrollInCourse(validatedId);
      return CourseDtoMapper.fromEnrollmentDto(enrollment);
    });
  }

  @override
  Future<CourseEnrollmentRecord> withdrawFromCourse(String courseId) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final enrollment = await client.enrollment.withdrawFromCourse(
        validatedId,
      );
      return CourseDtoMapper.fromEnrollmentDto(enrollment);
    });
  }

  @override
  Future<List<CourseEnrollmentRecord>> getMyEnrollments() {
    return _guard(() async {
      final enrollments = await client.enrollment.getMyEnrollments();
      return enrollments.map(CourseDtoMapper.fromEnrollmentDto).toList();
    });
  }

  @override
  Future<List<TeacherCourseItem>> getTeacherCourses() {
    return _guard(() async {
      final courses = await client.course.getTeacherCourses();
      return courses.map(CourseDtoMapper.fromTeacherCourseDto).toList();
    });
  }

  @override
  Future<TeacherCourseItem> createCourse(CourseFormInput input) {
    return _guard(() async {
      final validated = CourseInputValidator.normalizeAndValidateCourse(input);
      final created = await client.course.createCourse(
        CourseDtoMapper.toCourseRequest(validated),
      );
      return CourseDtoMapper.fromTeacherCourseDto(created);
    });
  }

  @override
  Future<TeacherCourseItem> updateCourse(
    String courseId,
    CourseFormInput input,
  ) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final validated = CourseInputValidator.normalizeAndValidateCourse(input);
      final updated = await client.course.updateCourse(
        validatedId,
        CourseDtoMapper.toCourseRequest(validated),
      );
      return CourseDtoMapper.fromTeacherCourseDto(updated);
    });
  }

  @override
  Future<TeacherCourseItem> publishCourse(String courseId, bool isPublished) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final updated = await client.course.publishCourse(
        validatedId,
        isPublished,
      );
      return CourseDtoMapper.fromTeacherCourseDto(updated);
    });
  }

  @override
  Future<CourseSubjectItem> createSubject(
    String courseId,
    SubjectFormInput input,
  ) {
    return _guard(() async {
      final validatedId = _requireUuid(courseId, fieldName: 'Course ID');
      final validated = CourseInputValidator.normalizeAndValidateSubject(input);
      final created = await client.course.createSubject(
        validatedId,
        CourseDtoMapper.toSubjectRequest(validated),
      );
      return CourseDtoMapper.fromSubjectDto(created);
    });
  }

  @override
  Future<CourseSubjectItem> updateSubject(
    String subjectId,
    SubjectFormInput input,
  ) {
    return _guard(() async {
      final validatedId = _requireUuid(subjectId, fieldName: 'Subject ID');
      final validated = CourseInputValidator.normalizeAndValidateSubject(input);
      final updated = await client.course.updateSubject(
        validatedId,
        CourseDtoMapper.toSubjectRequest(validated),
      );
      return CourseDtoMapper.fromSubjectDto(updated);
    });
  }

  String _requireUuid(String raw, {required String fieldName}) {
    final error = CourseInputValidator.validateUuid(raw, fieldName: fieldName);
    if (error != null) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.invalidInput,
        userMessage: error,
      );
    }
    return raw.trim().toLowerCase();
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error) {
      final mapped = CourseErrorMapper.map(error);
      if (mapped.isUnauthorized && onUnauthorized != null) {
        await onUnauthorized!();
      }
      throw mapped;
    }
  }
}
