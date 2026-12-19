import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../auth/role_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import '../mastery/mastery_service.dart';
import 'course_validator.dart';

/// Backend service encapsulating course, subject, and ownership rules.
abstract final class CourseService {
  /// Parses and validates a UUID string, throwing [CourseException] on error.
  static UuidValue parseCourseId(
    String raw, {
    String fieldName = 'Course ID',
  }) {
    try {
      return UuidValue.fromString(
        CourseValidator.validateUuid(raw, fieldName: fieldName),
      );
    } on FormatException catch (e) {
      throw CourseException(
        reason: CourseErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  /// Ensures [authUserId] currently holds [AppRole.teacher] in PostgreSQL.
  static Future<void> requireTeacher(
    Session session,
    UuidValue authUserId, {
    Transaction? transaction,
  }) async {
    final role = await RoleService.getVerifiedRole(
      session,
      authUserId,
      transaction: transaction,
    );
    if (role != AppRole.teacher) {
      throw CourseException(
        reason: CourseErrorReason.forbidden,
        message: 'This action is restricted to teacher accounts.',
      );
    }
  }

  /// Ensures [authUserId] currently holds [AppRole.student] in PostgreSQL.
  static Future<void> requireStudent(
    Session session,
    UuidValue authUserId, {
    Transaction? transaction,
  }) async {
    final role = await RoleService.getVerifiedRole(
      session,
      authUserId,
      transaction: transaction,
    );
    if (role != AppRole.student) {
      throw CourseException(
        reason: CourseErrorReason.forbidden,
        message: 'This action is restricted to student accounts.',
      );
    }
  }

  /// Returns the course if owned by [teacherAuthUserId], else throws.
  static Future<Course> requireOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId, {
    Transaction? transaction,
  }) async {
    await requireTeacher(session, teacherAuthUserId, transaction: transaction);

    final course = await Course.db.findById(
      session,
      courseId,
      transaction: transaction,
    );
    if (course == null) {
      throw CourseException(
        reason: CourseErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    if (course.instructorAuthUserId != teacherAuthUserId) {
      throw CourseException(
        reason: CourseErrorReason.forbidden,
        message: 'You are not authorized to manage this course.',
      );
    }
    return course;
  }

  /// Verifies that [authUserId] is either the owning teacher or an actively
  /// enrolled student of a published course.
  static Future<Course> requireCourseAccess(
    Session session,
    UuidValue authUserId,
    UuidValue courseId, {
    Transaction? transaction,
  }) async {
    final course = await Course.db.findById(
      session,
      courseId,
      transaction: transaction,
    );
    if (course == null) {
      throw CourseException(
        reason: CourseErrorReason.notFound,
        message: 'Course not found.',
      );
    }

    final role = await RoleService.getVerifiedRole(
      session,
      authUserId,
      transaction: transaction,
    );
    if (role == AppRole.teacher && course.instructorAuthUserId == authUserId) {
      return course;
    }

    if (role == AppRole.student && course.isPublished) {
      final enrollment = await CourseEnrollment.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(courseId) &
            t.studentAuthUserId.equals(authUserId) &
            t.status.equals(EnrollmentStatus.active),
        transaction: transaction,
      );
      if (enrollment != null) {
        return course;
      }
    }

    throw CourseException(
      reason: CourseErrorReason.forbidden,
      message: 'You do not have access to this course.',
    );
  }

  static Future<TeacherCourseSummaryDto> createCourse(
    Session session,
    UuidValue teacherAuthUserId,
    CourseRequest request,
  ) async {
    final validated = _validateCourseOrThrow(request);
    final instructorName = await _resolveInstructorName(
      session,
      teacherAuthUserId,
      requestedName: validated.instructorDisplayName,
    );

    final created = await session.db.transaction((tx) async {
      await requireTeacher(session, teacherAuthUserId, transaction: tx);

      final existing = await Course.db.findFirstRow(
        session,
        where: (t) => t.code.equals(validated.code),
        transaction: tx,
      );
      if (existing != null) {
        throw CourseException(
          reason: CourseErrorReason.alreadyExists,
          message: 'A course with code ${validated.code} already exists.',
        );
      }

      final now = DateTime.now().toUtc();
      try {
        return await Course.db.insertRow(
          session,
          Course(
            code: validated.code,
            title: validated.title,
            description: validated.description,
            instructorAuthUserId: teacherAuthUserId,
            instructorDisplayName: instructorName,
            isPublished: false,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message: 'A course with code ${validated.code} already exists.',
          );
        }
        rethrow;
      }
    });

    return _toTeacherSummary(
      created,
      subjectCount: 0,
      activeEnrollmentCount: 0,
    );
  }

  static Future<TeacherCourseSummaryDto> updateCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
    CourseRequest request,
  ) async {
    final validated = _validateCourseOrThrow(request);

    final updated = await session.db.transaction((tx) async {
      final course = await requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
        transaction: tx,
      );

      if (course.code != validated.code) {
        final conflict = await Course.db.findFirstRow(
          session,
          where: (t) => t.code.equals(validated.code),
          transaction: tx,
        );
        if (conflict != null) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message: 'A course with code ${validated.code} already exists.',
          );
        }
      }

      try {
        return await Course.db.updateRow(
          session,
          course.copyWith(
            code: validated.code,
            title: validated.title,
            description: validated.description,
            instructorDisplayName:
                validated.instructorDisplayName ?? course.instructorDisplayName,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message: 'A course with code ${validated.code} already exists.',
          );
        }
        rethrow;
      }
    });

    final counts = await _loadCourseCounts(session, updated.id!);
    return _toTeacherSummary(
      updated,
      subjectCount: counts.subjectCount,
      activeEnrollmentCount: counts.activeEnrollmentCount,
    );
  }

  static Future<TeacherCourseSummaryDto> setCoursePublished(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
    bool isPublished,
  ) async {
    final updated = await session.db.transaction((tx) async {
      final course = await requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
        transaction: tx,
      );
      return await Course.db.updateRow(
        session,
        course.copyWith(
          isPublished: isPublished,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    final counts = await _loadCourseCounts(session, updated.id!);
    return _toTeacherSummary(
      updated,
      subjectCount: counts.subjectCount,
      activeEnrollmentCount: counts.activeEnrollmentCount,
    );
  }

  static Future<SubjectDto> createSubject(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
    SubjectRequest request,
  ) async {
    final validated = _validateSubjectOrThrow(request);

    final created = await session.db.transaction((tx) async {
      await requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
        transaction: tx,
      );

      final existing = await Subject.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(courseId) & t.code.equals(validated.code),
        transaction: tx,
      );
      if (existing != null) {
        throw CourseException(
          reason: CourseErrorReason.alreadyExists,
          message:
              'Subject code ${validated.code} already exists in this course.',
        );
      }

      final now = DateTime.now().toUtc();
      try {
        return await Subject.db.insertRow(
          session,
          Subject(
            courseId: courseId,
            code: validated.code,
            title: validated.title,
            description: validated.description,
            sortOrder: validated.sortOrder,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message:
                'Subject code ${validated.code} already exists in this course.',
          );
        }
        rethrow;
      }
    });

    return _toSubjectDto(created);
  }

  static Future<SubjectDto> updateSubject(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue subjectId,
    SubjectRequest request,
  ) async {
    final validated = _validateSubjectOrThrow(request);

    final updated = await session.db.transaction((tx) async {
      final subject = await Subject.db.findById(
        session,
        subjectId,
        transaction: tx,
      );
      if (subject == null) {
        throw CourseException(
          reason: CourseErrorReason.notFound,
          message: 'Subject not found.',
        );
      }

      await requireOwnedCourse(
        session,
        teacherAuthUserId,
        subject.courseId,
        transaction: tx,
      );

      if (subject.code != validated.code) {
        final conflict = await Subject.db.findFirstRow(
          session,
          where: (t) =>
              t.courseId.equals(subject.courseId) &
              t.code.equals(validated.code),
          transaction: tx,
        );
        if (conflict != null) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message:
                'Subject code ${validated.code} already exists in this course.',
          );
        }
      }

      try {
        return await Subject.db.updateRow(
          session,
          subject.copyWith(
            code: validated.code,
            title: validated.title,
            description: validated.description,
            sortOrder: validated.sortOrder,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      } on DatabaseQueryException catch (e) {
        if (e.code == PgErrorCode.uniqueViolation) {
          throw CourseException(
            reason: CourseErrorReason.alreadyExists,
            message:
                'Subject code ${validated.code} already exists in this course.',
          );
        }
        rethrow;
      }
    });

    return _toSubjectDto(updated);
  }

  static Future<List<CourseCatalogItemDto>> listAvailableCourses(
    Session session,
    UuidValue authUserId,
  ) async {
    final published = await Course.db.find(
      session,
      where: (t) => t.isPublished.equals(true),
      orderBy: (t) => t.code,
    );
    if (published.isEmpty) return [];

    final courseIds = published.map((c) => c.id!).toSet();
    final subjects = await Subject.db.find(
      session,
      where: (t) => t.courseId.inSet(courseIds),
    );
    final subjectCounts = <UuidValue, int>{};
    for (final subject in subjects) {
      subjectCounts[subject.courseId] =
          (subjectCounts[subject.courseId] ?? 0) + 1;
    }

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(authUserId) &
          t.status.equals(EnrollmentStatus.active) &
          t.courseId.inSet(courseIds),
    );
    final enrolledIds = enrollments.map((e) => e.courseId).toSet();

    return published
        .map(
          (course) => CourseCatalogItemDto(
            courseId: course.id!.toString(),
            code: course.code,
            title: course.title,
            description: course.description,
            instructorName: course.instructorDisplayName,
            subjectCount: subjectCounts[course.id!] ?? 0,
            isEnrolled: enrolledIds.contains(course.id!),
          ),
        )
        .toList();
  }

  /// Returns active enrolled courses for the student with truthful zero /
  /// `unassessed` progress fields until assessments and mastery exist.
  static Future<List<EnrolledCourseSummaryDto>> getStudentCourses(
    Session session,
    UuidValue studentAuthUserId,
  ) async {
    await requireStudent(session, studentAuthUserId);

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
      orderBy: (t) => t.enrolledAt.desc(),
    );
    if (enrollments.isEmpty) return [];

    final courseIds = enrollments.map((e) => e.courseId).toSet();
    final courses = await Course.db.find(
      session,
      where: (t) => t.id.inSet(courseIds),
    );
    final courseById = {for (final c in courses) c.id!: c};

    final result = <EnrolledCourseSummaryDto>[];
    for (final enrollment in enrollments) {
      final course = courseById[enrollment.courseId];
      if (course == null) continue;
      result.add(
        await _buildEnrolledSummary(
          session,
          course,
          studentAuthUserId: studentAuthUserId,
        ),
      );
    }
    return result;
  }

  static Future<List<TeacherCourseSummaryDto>> getTeacherCourses(
    Session session,
    UuidValue teacherAuthUserId,
  ) async {
    await requireTeacher(session, teacherAuthUserId);

    final courses = await Course.db.find(
      session,
      where: (t) => t.instructorAuthUserId.equals(teacherAuthUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (courses.isEmpty) return [];

    final courseIds = courses.map((c) => c.id!).toSet();
    final subjects = await Subject.db.find(
      session,
      where: (t) => t.courseId.inSet(courseIds),
    );
    final subjectCounts = <UuidValue, int>{};
    for (final s in subjects) {
      subjectCounts[s.courseId] = (subjectCounts[s.courseId] ?? 0) + 1;
    }

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.inSet(courseIds) &
          t.status.equals(EnrollmentStatus.active),
    );
    final enrollmentCounts = <UuidValue, int>{};
    for (final e in enrollments) {
      enrollmentCounts[e.courseId] = (enrollmentCounts[e.courseId] ?? 0) + 1;
    }

    return courses
        .map(
          (course) => _toTeacherSummary(
            course,
            subjectCount: subjectCounts[course.id!] ?? 0,
            activeEnrollmentCount: enrollmentCounts[course.id!] ?? 0,
          ),
        )
        .toList();
  }

  static Future<CourseDetailDto> getCourseDetails(
    Session session,
    UuidValue authUserId,
    UuidValue courseId,
  ) async {
    final course = await requireCourseAccess(session, authUserId, courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final summary = role == AppRole.student
        ? await _buildEnrolledSummary(
            session,
            course,
            studentAuthUserId: authUserId,
          )
        : toEnrolledSummary(course);
    final approvedConcepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
      orderBy: (t) => t.normalizedName,
      limit: 5,
    );
    var activeRecoveryTaskCount = 0;
    if (role == AppRole.student) {
      final activePlan = await RecoveryPlan.db.findFirstRow(
        session,
        where: (t) =>
            t.studentAuthUserId.equals(authUserId) &
            t.courseId.equals(courseId) &
            t.status.equals(RecoveryPlanStatus.active),
        orderBy: (t) => t.createdAt.desc(),
      );
      if (activePlan != null) {
        activeRecoveryTaskCount = await RecoveryActivity.db.count(
          session,
          where: (t) =>
              t.recoveryPlanId.equals(activePlan.id!) &
              (t.status.equals(RecoveryActivityStatus.pending) |
                  t.status.equals(RecoveryActivityStatus.inProgress)),
        );
      }
    }
    return CourseDetailDto(
      course: summary,
      description: course.description ?? '',
      conceptHighlights: approvedConcepts.map((c) => c.normalizedName).toList(),
      recentMilestone: '',
      activeRecoveryTaskCount: activeRecoveryTaskCount,
    );
  }

  static Future<List<SubjectDto>> getCourseSubjects(
    Session session,
    UuidValue authUserId,
    UuidValue courseId,
  ) async {
    await requireCourseAccess(session, authUserId, courseId);
    final subjects = await Subject.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      orderBy: (t) => t.sortOrder,
    );
    return subjects.map(_toSubjectDto).toList();
  }

  static Future<EnrolledCourseSummaryDto> _buildEnrolledSummary(
    Session session,
    Course course, {
    required UuidValue studentAuthUserId,
  }) async {
    final courseId = course.id!;
    final totalConcepts = await Concept.db.count(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
    );
    final latestSnapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.isLatest.equals(true),
    );
    final masteredCount = latestSnapshots
        .where((s) => s.band == MasteryBand.mastered)
        .length;
    final avgMastery = latestSnapshots.isEmpty
        ? 0.0
        : latestSnapshots.fold<double>(
                0.0,
                (sum, s) => sum + s.masteryPercent,
              ) /
              latestSnapshots.length;
    final avgConfidence = latestSnapshots.isEmpty
        ? 0.0
        : latestSnapshots.fold<double>(0.0, (sum, s) => sum + s.confidence) /
              latestSnapshots.length;
    final band = MasteryService.toMasteryBand(
      MasteryCalculationEngine.classifyOverallBand(
        assessedConceptCount: latestSnapshots.length,
        averageMasteryPercent: avgMastery,
        averageConfidence: avgConfidence,
      ),
    );
    final completionPercent = totalConcepts > 0
        ? ((latestSnapshots.length / totalConcepts) * 100.0).clamp(0.0, 100.0)
        : 0.0;

    final publishedAssessments = await Assessment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(AssessmentStatus.published),
    );
    var upcomingCount = publishedAssessments.length;
    if (publishedAssessments.isNotEmpty) {
      final assessmentIds = publishedAssessments.map((a) => a.id!).toSet();
      final submitted = await AssessmentAttempt.db.find(
        session,
        where: (t) =>
            t.studentAuthUserId.equals(studentAuthUserId) &
            t.assessmentId.inSet(assessmentIds) &
            t.status.equals(AttemptStatus.submitted),
      );
      final submittedIds = submitted.map((a) => a.assessmentId).toSet();
      upcomingCount = publishedAssessments
          .where((a) => !submittedIds.contains(a.id!))
          .length;
    }

    return EnrolledCourseSummaryDto(
      courseId: courseId.toString(),
      code: course.code,
      title: course.title,
      instructorName: course.instructorDisplayName,
      completionPercent: (completionPercent * 100.0).round() / 100.0,
      averageMasteryPercent: (avgMastery * 100.0).round() / 100.0,
      masteryBand: band,
      totalConcepts: totalConcepts,
      masteredConcepts: masteredCount,
      upcomingAssessmentCount: upcomingCount,
    );
  }

  /// Maps a [Course] to [EnrolledCourseSummaryDto] with truthful unassessed
  /// defaults when student-specific evidence is not applicable.
  static EnrolledCourseSummaryDto toEnrolledSummary(Course course) {
    return EnrolledCourseSummaryDto(
      courseId: course.id!.toString(),
      code: course.code,
      title: course.title,
      instructorName: course.instructorDisplayName,
      completionPercent: 0.0,
      averageMasteryPercent: 0.0,
      masteryBand: MasteryBand.unassessed,
      totalConcepts: 0,
      masteredConcepts: 0,
      upcomingAssessmentCount: 0,
    );
  }

  static Future<String> _resolveInstructorName(
    Session session,
    UuidValue teacherAuthUserId, {
    String? requestedName,
  }) async {
    if (requestedName != null) return requestedName;
    final profile = await AuthServices.instance.userProfiles
        .maybeFindUserProfileByUserId(
          session,
          teacherAuthUserId,
        );
    final fullName = profile?.fullName?.trim();
    if (fullName != null && fullName.length >= 2) {
      return fullName.length <= CourseValidator.maxInstructorNameLength
          ? fullName
          : fullName.substring(0, CourseValidator.maxInstructorNameLength);
    }
    final userName = profile?.userName?.trim();
    if (userName != null && userName.length >= 2) {
      return userName.length <= CourseValidator.maxInstructorNameLength
          ? userName
          : userName.substring(0, CourseValidator.maxInstructorNameLength);
    }
    return 'Course Instructor';
  }

  static Future<({int subjectCount, int activeEnrollmentCount})>
  _loadCourseCounts(Session session, UuidValue courseId) async {
    final subjectCount = await Subject.db.count(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final activeEnrollmentCount = await CourseEnrollment.db.count(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    return (
      subjectCount: subjectCount,
      activeEnrollmentCount: activeEnrollmentCount,
    );
  }

  static ValidatedCourseInput _validateCourseOrThrow(CourseRequest request) {
    try {
      return CourseValidator.validateCourse(
        code: request.code,
        title: request.title,
        description: request.description,
        instructorDisplayName: request.instructorDisplayName,
      );
    } on FormatException catch (e) {
      throw CourseException(
        reason: CourseErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  static ValidatedSubjectInput _validateSubjectOrThrow(SubjectRequest request) {
    try {
      return CourseValidator.validateSubject(
        code: request.code,
        title: request.title,
        description: request.description,
        sortOrder: request.sortOrder,
      );
    } on FormatException catch (e) {
      throw CourseException(
        reason: CourseErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  static TeacherCourseSummaryDto _toTeacherSummary(
    Course course, {
    required int subjectCount,
    required int activeEnrollmentCount,
  }) {
    return TeacherCourseSummaryDto(
      courseId: course.id!.toString(),
      code: course.code,
      title: course.title,
      description: course.description,
      instructorName: course.instructorDisplayName,
      isPublished: course.isPublished,
      subjectCount: subjectCount,
      activeEnrollmentCount: activeEnrollmentCount,
      createdAt: course.createdAt,
      updatedAt: course.updatedAt,
    );
  }

  static SubjectDto _toSubjectDto(Subject subject) {
    return SubjectDto(
      subjectId: subject.id!.toString(),
      courseId: subject.courseId.toString(),
      code: subject.code,
      title: subject.title,
      description: subject.description,
      sortOrder: subject.sortOrder,
      createdAt: subject.createdAt,
      updatedAt: subject.updatedAt,
    );
  }
}
