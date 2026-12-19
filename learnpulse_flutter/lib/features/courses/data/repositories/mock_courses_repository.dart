import '../../../../core/theme/app_colors.dart';
import '../../domain/models/course_models.dart';
import '../../domain/repositories/courses_repository.dart';
import '../../domain/validators/course_input_validator.dart';
import '../fixtures/mock_courses_fixtures.dart';

/// Development [CoursesRepository] backed by in-memory [MockCoursesFixtures]
/// for `ALLOW_DEMO_PREVIEW=true` and widget/controller tests.
class MockCoursesRepository implements CoursesRepository {
  MockCoursesRepository({
    MockCoursesFixtures? fixtures,
    this.simulatedDelay = Duration.zero,
  }) : _fixtures = fixtures ?? MockCoursesFixtures();

  final MockCoursesFixtures _fixtures;
  final Duration simulatedDelay;

  @override
  bool get isDevelopmentFixture => true;

  Future<void> _delayIfConfigured() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
  }

  @override
  Future<List<CourseCatalogItem>> listAvailableCourses() async {
    await _delayIfConfigured();
    final published = _fixtures.courses.where((c) => c.isPublished).toList()
      ..sort((a, b) => a.code.compareTo(b.code));
    return published.map((course) {
      final enrolled =
          _fixtures.studentEnrollments[course.courseId]?.isActive ?? false;
      return CourseCatalogItem(
        courseId: course.courseId,
        code: course.code,
        title: course.title,
        description: course.description,
        instructorName: course.instructorName,
        subjectCount: course.subjectCount,
        isEnrolled: enrolled,
      );
    }).toList();
  }

  @override
  Future<List<CourseMasterySnapshot>> getMyCourses() async {
    await _delayIfConfigured();
    final activeEnrollments =
        _fixtures.studentEnrollments.values.where((e) => e.isActive).toList()
          ..sort((a, b) => b.enrolledAt.compareTo(a.enrolledAt));

    return activeEnrollments.map((enrollment) {
      final existing = _fixtures.studentMasteryByCourse[enrollment.courseId];
      if (existing != null) return existing;
      return CourseMasterySnapshot(
        courseId: enrollment.courseId,
        code: enrollment.courseCode,
        title: enrollment.courseTitle,
        instructorName: enrollment.instructorName,
        completionPercent: 0,
        averageMasteryPercent: 0,
        masteryBand: MasteryBand.unassessed,
        totalConcepts: 0,
        masteredConcepts: 0,
        upcomingAssessmentCount: 0,
      );
    }).toList();
  }

  @override
  Future<CourseDetails> getCourseDetails(String courseId) async {
    await _delayIfConfigured();
    final course = _findCourseOrThrow(courseId);
    final enrollment = _fixtures.studentEnrollments[course.courseId];
    if (enrollment == null || !enrollment.isActive || !course.isPublished) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.forbidden,
        userMessage: 'You do not have access to this course.',
      );
    }

    final summary =
        _fixtures.studentMasteryByCourse[courseId] ??
        CourseMasterySnapshot(
          courseId: course.courseId,
          code: course.code,
          title: course.title,
          instructorName: course.instructorName,
          completionPercent: 0,
          averageMasteryPercent: 0,
          masteryBand: MasteryBand.unassessed,
          totalConcepts: 0,
          masteredConcepts: 0,
          upcomingAssessmentCount: 0,
        );
    final subjects = _fixtures.subjectsByCourse[courseId] ?? const [];

    return CourseDetails(
      summary: summary,
      description:
          course.description ??
          'Published course instructed by ${course.instructorName}.',
      conceptHighlights: subjects.map((s) => s.title).take(5).toList(),
      recentMilestone: summary.masteredConcepts > 0
          ? '${summary.masteredConcepts} of ${summary.totalConcepts} concepts mastered'
          : 'No mastery evidence recorded yet',
      activeRecoveryTaskCount: 0,
    );
  }

  @override
  Future<List<CourseSubjectItem>> getCourseSubjects(String courseId) async {
    await _delayIfConfigured();
    _findCourseOrThrow(courseId);
    final subjects = List<CourseSubjectItem>.from(
      _fixtures.subjectsByCourse[courseId] ?? const [],
    )..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return subjects;
  }

  @override
  Future<CourseEnrollmentRecord> enrollInCourse(String courseId) async {
    await _delayIfConfigured();
    final course = _findCourseOrThrow(courseId);
    if (!course.isPublished) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.unpublished,
        userMessage: 'This course is not published for enrollment.',
      );
    }

    final existing = _fixtures.studentEnrollments[courseId];
    if (existing != null && existing.isActive) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.alreadyExists,
        userMessage: 'You are already enrolled in this course.',
      );
    }

    final now = DateTime.now().toUtc();
    final record = CourseEnrollmentRecord(
      courseId: course.courseId,
      courseCode: course.code,
      courseTitle: course.title,
      instructorName: course.instructorName,
      status: CourseEnrollmentState.active,
      enrolledAt: existing?.enrolledAt ?? now,
      updatedAt: now,
    );
    _fixtures.studentEnrollments[courseId] = record;

    final idx = _fixtures.courses.indexWhere((c) => c.courseId == courseId);
    if (idx >= 0) {
      final current = _fixtures.courses[idx];
      _fixtures.courses[idx] = TeacherCourseItem(
        courseId: current.courseId,
        code: current.code,
        title: current.title,
        description: current.description,
        instructorName: current.instructorName,
        isPublished: current.isPublished,
        subjectCount: current.subjectCount,
        activeEnrollmentCount: current.activeEnrollmentCount + 1,
        createdAt: current.createdAt,
        updatedAt: now,
      );
    }
    return record;
  }

  @override
  Future<CourseEnrollmentRecord> withdrawFromCourse(String courseId) async {
    await _delayIfConfigured();
    _findCourseOrThrow(courseId);
    final existing = _fixtures.studentEnrollments[courseId];
    if (existing == null || !existing.isActive) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.invalidState,
        userMessage: 'No active enrollment exists for this course.',
      );
    }

    final now = DateTime.now().toUtc();
    final withdrawn = CourseEnrollmentRecord(
      courseId: existing.courseId,
      courseCode: existing.courseCode,
      courseTitle: existing.courseTitle,
      instructorName: existing.instructorName,
      status: CourseEnrollmentState.withdrawn,
      enrolledAt: existing.enrolledAt,
      updatedAt: now,
    );
    _fixtures.studentEnrollments[courseId] = withdrawn;

    final idx = _fixtures.courses.indexWhere((c) => c.courseId == courseId);
    if (idx >= 0) {
      final current = _fixtures.courses[idx];
      _fixtures.courses[idx] = TeacherCourseItem(
        courseId: current.courseId,
        code: current.code,
        title: current.title,
        description: current.description,
        instructorName: current.instructorName,
        isPublished: current.isPublished,
        subjectCount: current.subjectCount,
        activeEnrollmentCount: current.activeEnrollmentCount > 0
            ? current.activeEnrollmentCount - 1
            : 0,
        createdAt: current.createdAt,
        updatedAt: now,
      );
    }
    return withdrawn;
  }

  @override
  Future<List<CourseEnrollmentRecord>> getMyEnrollments() async {
    await _delayIfConfigured();
    final list = _fixtures.studentEnrollments.values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  @override
  Future<List<TeacherCourseItem>> getTeacherCourses() async {
    await _delayIfConfigured();
    final list = List<TeacherCourseItem>.from(_fixtures.courses)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  @override
  Future<TeacherCourseItem> createCourse(CourseFormInput input) async {
    await _delayIfConfigured();
    final validated = _validateCourseOrThrow(input);
    final duplicate = _fixtures.courses.any((c) => c.code == validated.code);
    if (duplicate) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.alreadyExists,
        userMessage: 'A course with code ${validated.code} already exists.',
      );
    }

    final now = DateTime.now().toUtc();
    final created = TeacherCourseItem(
      courseId: _fixtures.nextUuid('11111111'),
      code: validated.code,
      title: validated.title,
      description: validated.description,
      instructorName: validated.instructorDisplayName ?? 'Demo Instructor',
      isPublished: false,
      subjectCount: 0,
      activeEnrollmentCount: 0,
      createdAt: now,
      updatedAt: now,
    );
    _fixtures.courses.insert(0, created);
    _fixtures.subjectsByCourse[created.courseId] = [];
    return created;
  }

  @override
  Future<TeacherCourseItem> updateCourse(
    String courseId,
    CourseFormInput input,
  ) async {
    await _delayIfConfigured();
    final idx = _fixtures.courses.indexWhere((c) => c.courseId == courseId);
    if (idx < 0) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.notFound,
        userMessage: 'Course not found.',
      );
    }
    final validated = _validateCourseOrThrow(input);
    final conflict = _fixtures.courses.any(
      (c) => c.courseId != courseId && c.code == validated.code,
    );
    if (conflict) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.alreadyExists,
        userMessage: 'A course with code ${validated.code} already exists.',
      );
    }

    final current = _fixtures.courses[idx];
    final updated = TeacherCourseItem(
      courseId: current.courseId,
      code: validated.code,
      title: validated.title,
      description: validated.description,
      instructorName: validated.instructorDisplayName ?? current.instructorName,
      isPublished: current.isPublished,
      subjectCount: current.subjectCount,
      activeEnrollmentCount: current.activeEnrollmentCount,
      createdAt: current.createdAt,
      updatedAt: DateTime.now().toUtc(),
    );
    _fixtures.courses[idx] = updated;
    return updated;
  }

  @override
  Future<TeacherCourseItem> publishCourse(
    String courseId,
    bool isPublished,
  ) async {
    await _delayIfConfigured();
    final idx = _fixtures.courses.indexWhere((c) => c.courseId == courseId);
    if (idx < 0) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.notFound,
        userMessage: 'Course not found.',
      );
    }
    final current = _fixtures.courses[idx];
    final updated = TeacherCourseItem(
      courseId: current.courseId,
      code: current.code,
      title: current.title,
      description: current.description,
      instructorName: current.instructorName,
      isPublished: isPublished,
      subjectCount: current.subjectCount,
      activeEnrollmentCount: current.activeEnrollmentCount,
      createdAt: current.createdAt,
      updatedAt: DateTime.now().toUtc(),
    );
    _fixtures.courses[idx] = updated;
    return updated;
  }

  @override
  Future<CourseSubjectItem> createSubject(
    String courseId,
    SubjectFormInput input,
  ) async {
    await _delayIfConfigured();
    final courseIdx = _fixtures.courses.indexWhere(
      (c) => c.courseId == courseId,
    );
    if (courseIdx < 0) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.notFound,
        userMessage: 'Course not found.',
      );
    }
    final validated = _validateSubjectOrThrow(input);
    final list = _fixtures.subjectsByCourse.putIfAbsent(courseId, () => []);
    if (list.any((s) => s.code == validated.code)) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.alreadyExists,
        userMessage:
            'A subject with code ${validated.code} already exists in this course.',
      );
    }

    final now = DateTime.now().toUtc();
    final created = CourseSubjectItem(
      subjectId: _fixtures.nextUuid('22222222'),
      courseId: courseId,
      code: validated.code,
      title: validated.title,
      description: validated.description,
      sortOrder: validated.sortOrder,
      createdAt: now,
      updatedAt: now,
    );
    list.add(created);

    final course = _fixtures.courses[courseIdx];
    _fixtures.courses[courseIdx] = TeacherCourseItem(
      courseId: course.courseId,
      code: course.code,
      title: course.title,
      description: course.description,
      instructorName: course.instructorName,
      isPublished: course.isPublished,
      subjectCount: list.length,
      activeEnrollmentCount: course.activeEnrollmentCount,
      createdAt: course.createdAt,
      updatedAt: now,
    );
    return created;
  }

  @override
  Future<CourseSubjectItem> updateSubject(
    String subjectId,
    SubjectFormInput input,
  ) async {
    await _delayIfConfigured();
    final validated = _validateSubjectOrThrow(input);

    for (final entry in _fixtures.subjectsByCourse.entries) {
      final list = entry.value;
      final idx = list.indexWhere((s) => s.subjectId == subjectId);
      if (idx >= 0) {
        if (list.any(
          (s) => s.subjectId != subjectId && s.code == validated.code,
        )) {
          throw CourseRepositoryException(
            kind: CourseFailureKind.alreadyExists,
            userMessage:
                'A subject with code ${validated.code} already exists in this course.',
          );
        }
        final current = list[idx];
        final updated = CourseSubjectItem(
          subjectId: current.subjectId,
          courseId: current.courseId,
          code: validated.code,
          title: validated.title,
          description: validated.description,
          sortOrder: validated.sortOrder,
          createdAt: current.createdAt,
          updatedAt: DateTime.now().toUtc(),
        );
        list[idx] = updated;
        return updated;
      }
    }

    throw const CourseRepositoryException(
      kind: CourseFailureKind.notFound,
      userMessage: 'Subject not found.',
    );
  }

  TeacherCourseItem _findCourseOrThrow(String courseId) {
    final idx = _fixtures.courses.indexWhere((c) => c.courseId == courseId);
    if (idx < 0) {
      throw const CourseRepositoryException(
        kind: CourseFailureKind.notFound,
        userMessage: 'Course not found.',
      );
    }
    return _fixtures.courses[idx];
  }

  CourseFormInput _validateCourseOrThrow(CourseFormInput input) {
    try {
      return CourseInputValidator.normalizeAndValidateCourse(input);
    } on FormatException catch (e) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.invalidInput,
        userMessage: e.message,
      );
    }
  }

  SubjectFormInput _validateSubjectOrThrow(SubjectFormInput input) {
    try {
      return CourseInputValidator.normalizeAndValidateSubject(input);
    } on FormatException catch (e) {
      throw CourseRepositoryException(
        kind: CourseFailureKind.invalidInput,
        userMessage: e.message,
      );
    }
  }
}
