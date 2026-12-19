import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../generated/protocol.dart';
import 'question_generation_service.dart';
import 'question_generation_validator.dart';

/// Service managing teacher assessment creation, draft review, publication,
/// archiving, and student-safe assessment projection.
class AssessmentService {
  final QuestionGenerationService questionGenerator;

  const AssessmentService({
    this.questionGenerator = const QuestionGenerationService(),
  });

  static const AssessmentService instance = AssessmentService();

  /// Generates a draft diagnostic or practice assessment grounded in approved
  /// course concepts and persisted document chunks.
  Future<TeacherAssessmentDetailDto> createGeneratedAssessment(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    required AssessmentType type,
    required AssessmentGenerationConfig config,
  }) async {
    final course = await _requireOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );

    try {
      QuestionGenerationValidator.validateConfig(
        title: config.title,
        questionCount: config.questionCount,
        timeLimitMinutes: config.timeLimitMinutes,
      );
    } on FormatException catch (e) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidInput,
        message: e.message,
      );
    }

    UuidValue? subjectId;
    if (config.subjectId != null) {
      subjectId = _parseUuid(config.subjectId!, fieldName: 'Subject ID');
      final subject = await Subject.db.findById(session, subjectId);
      if (subject == null || subject.courseId != courseId) {
        throw AssessmentException(
          reason: AssessmentErrorReason.invalidInput,
          message: 'Subject does not belong to this course.',
        );
      }
    }

    List<UuidValue>? conceptIds;
    if (config.conceptIds != null && config.conceptIds!.isNotEmpty) {
      conceptIds = config.conceptIds!
          .map((id) => _parseUuid(id, fieldName: 'Concept ID'))
          .toList();
    }

    final questions = await questionGenerator.generateForCourse(
      session,
      course: course,
      assessmentType: type,
      questionCount: config.questionCount,
      conceptIdsFilter: conceptIds,
    );

    final totalMarks = questions.fold<double>(0.0, (sum, q) => sum + q.marks);
    final now = DateTime.now().toUtc();

    final created = await session.db.transaction((tx) async {
      final assessment = await Assessment.db.insertRow(
        session,
        Assessment(
          courseId: courseId,
          subjectId: subjectId,
          teacherAuthUserId: teacherAuthUserId,
          title: config.title.trim(),
          description: config.description?.trim().isEmpty == true
              ? null
              : config.description?.trim(),
          type: type,
          status: AssessmentStatus.draft,
          totalMarks: totalMarks,
          timeLimitMinutes: config.timeLimitMinutes,
          dueAt: config.dueAt?.toUtc(),
          questionCount: questions.length,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      final links = <AssessmentQuestion>[];
      for (var i = 0; i < questions.length; i++) {
        links.add(
          AssessmentQuestion(
            assessmentId: assessment.id!,
            questionId: questions[i].id!,
            questionOrder: i,
            marks: questions[i].marks,
          ),
        );
      }
      await AssessmentQuestion.db.insert(session, links, transaction: tx);
      return assessment;
    });

    return buildTeacherDetail(session, created);
  }

  /// Publishes a draft assessment after verifying it contains questions.
  Future<AssessmentSummaryDto> publishAssessment(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue assessmentId,
  }) async {
    final assessment = await _requireOwnedAssessment(
      session,
      teacherAuthUserId,
      assessmentId,
    );
    if (assessment.status == AssessmentStatus.published) {
      return toSummary(assessment);
    }
    if (assessment.status == AssessmentStatus.archived) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'Archived assessments cannot be republished.',
      );
    }
    if (assessment.questionCount <= 0) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'Cannot publish an assessment with zero questions.',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await Assessment.db.updateRow(
      session,
      assessment.copyWith(
        status: AssessmentStatus.published,
        publishedAt: now,
        updatedAt: now,
      ),
    );
    return toSummary(updated);
  }

  /// Archives an assessment owned by the teacher.
  Future<AssessmentSummaryDto> archiveAssessment(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue assessmentId,
  }) async {
    final assessment = await _requireOwnedAssessment(
      session,
      teacherAuthUserId,
      assessmentId,
    );
    if (assessment.status == AssessmentStatus.archived) {
      return toSummary(assessment);
    }
    final updated = await Assessment.db.updateRow(
      session,
      assessment.copyWith(
        status: AssessmentStatus.archived,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return toSummary(updated);
  }

  /// Lists assessments for a course respecting teacher/student visibility.
  Future<List<AssessmentSummaryDto>> getCourseAssessments(
    Session session, {
    required UuidValue authUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireCourseAccess(session, authUserId, courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;

    final rows = await Assessment.db.find(
      session,
      where: (t) => isOwningTeacher
          ? t.courseId.equals(courseId)
          : t.courseId.equals(courseId) &
                t.status.equals(AssessmentStatus.published),
      orderBy: (t) => t.createdAt.desc(),
    );
    return rows.map(toSummary).toList();
  }

  /// Returns a student-safe assessment view (no answer keys or explanations).
  Future<StudentAssessmentDto> getStudentAssessment(
    Session session, {
    required UuidValue authUserId,
    required UuidValue assessmentId,
  }) async {
    final assessment = await Assessment.db.findById(session, assessmentId);
    if (assessment == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Assessment not found.',
      );
    }

    final course = await _requireCourseAccess(
      session,
      authUserId,
      assessment.courseId,
    );
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;

    if (!isOwningTeacher && assessment.status != AssessmentStatus.published) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'This assessment is not published.',
      );
    }

    if (!isOwningTeacher && assessment.type == AssessmentType.reassessment) {
      final ownedSession = await ReassessmentSession.db.findFirstRow(
        session,
        where: (t) =>
            t.assessmentId.equals(assessmentId) &
            t.studentAuthUserId.equals(authUserId),
      );
      if (ownedSession == null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.forbidden,
          message: 'You are not authorized to view this reassessment.',
        );
      }
    }

    return buildStudentAssessment(session, assessment);
  }

  /// Returns teacher-only assessment detail including answer keys for review.
  Future<TeacherAssessmentDetailDto> getTeacherAssessmentDetail(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue assessmentId,
  }) async {
    final assessment = await _requireOwnedAssessment(
      session,
      teacherAuthUserId,
      assessmentId,
    );
    return buildTeacherDetail(session, assessment);
  }

  /// Builds a student-safe [StudentAssessmentDto] stripping all answer keys.
  Future<StudentAssessmentDto> buildStudentAssessment(
    Session session,
    Assessment assessment,
  ) async {
    final links = await AssessmentQuestion.db.find(
      session,
      where: (t) => t.assessmentId.equals(assessment.id!),
      orderBy: (t) => t.questionOrder,
    );
    if (links.isEmpty) {
      return StudentAssessmentDto(
        summary: toSummary(assessment),
        questions: const [],
      );
    }

    final questionIds = links.map((l) => l.questionId).toSet();
    final questions = await Question.db.find(
      session,
      where: (t) => t.id.inSet(questionIds),
    );
    final qById = {for (final q in questions) q.id!: q};

    final options = await QuestionOption.db.find(
      session,
      where: (t) => t.questionId.inSet(questionIds),
      orderBy: (t) => t.optionOrder,
    );
    final optsByQ = <UuidValue, List<StudentQuestionOptionDto>>{};
    for (final opt in options) {
      optsByQ
          .putIfAbsent(opt.questionId, () => <StudentQuestionOptionDto>[])
          .add(
            StudentQuestionOptionDto(
              optionId: opt.id!.toString(),
              optionText: opt.optionText,
              optionOrder: opt.optionOrder,
            ),
          );
    }

    final dtoQuestions = <StudentQuestionDto>[];
    for (final link in links) {
      final q = qById[link.questionId];
      if (q == null) continue;
      dtoQuestions.add(
        StudentQuestionDto(
          questionId: q.id!.toString(),
          conceptId: q.conceptId?.toString(),
          type: q.type,
          questionText: q.questionText,
          difficulty: q.difficulty,
          marks: link.marks,
          questionOrder: link.questionOrder,
          options: optsByQ[q.id!] ?? const [],
        ),
      );
    }

    return StudentAssessmentDto(
      summary: toSummary(assessment),
      questions: dtoQuestions,
    );
  }

  Future<TeacherAssessmentDetailDto> buildTeacherDetail(
    Session session,
    Assessment assessment,
  ) async {
    final links = await AssessmentQuestion.db.find(
      session,
      where: (t) => t.assessmentId.equals(assessment.id!),
      orderBy: (t) => t.questionOrder,
    );
    if (links.isEmpty) {
      return TeacherAssessmentDetailDto(
        summary: toSummary(assessment),
        questions: const [],
      );
    }

    final questionIds = links.map((l) => l.questionId).toSet();
    final questions = await Question.db.find(
      session,
      where: (t) => t.id.inSet(questionIds),
    );
    final qById = {for (final q in questions) q.id!: q};

    final options = await QuestionOption.db.find(
      session,
      where: (t) => t.questionId.inSet(questionIds),
      orderBy: (t) => t.optionOrder,
    );
    final optsByQ = <UuidValue, List<TeacherQuestionOptionDto>>{};
    for (final opt in options) {
      optsByQ
          .putIfAbsent(opt.questionId, () => <TeacherQuestionOptionDto>[])
          .add(
            TeacherQuestionOptionDto(
              optionId: opt.id!.toString(),
              optionText: opt.optionText,
              optionOrder: opt.optionOrder,
              isCorrect: opt.isCorrect,
            ),
          );
    }

    final dtoQuestions = <TeacherQuestionDto>[];
    for (final link in links) {
      final q = qById[link.questionId];
      if (q == null) continue;
      dtoQuestions.add(
        TeacherQuestionDto(
          questionId: q.id!.toString(),
          conceptId: q.conceptId?.toString(),
          type: q.type,
          questionText: q.questionText,
          difficulty: q.difficulty,
          marks: link.marks,
          questionOrder: link.questionOrder,
          options: optsByQ[q.id!] ?? const [],
          correctBooleanAnswer: q.correctBooleanAnswer,
          explanation: q.explanation,
          sourceDocumentId: q.sourceDocumentId?.toString(),
          sourcePageNumber: q.sourcePageNumber,
        ),
      );
    }

    return TeacherAssessmentDetailDto(
      summary: toSummary(assessment),
      questions: dtoQuestions,
    );
  }

  AssessmentSummaryDto toSummary(Assessment assessment) {
    return AssessmentSummaryDto(
      assessmentId: assessment.id!.toString(),
      courseId: assessment.courseId.toString(),
      subjectId: assessment.subjectId?.toString(),
      title: assessment.title,
      description: assessment.description,
      type: assessment.type,
      status: assessment.status,
      totalMarks: assessment.totalMarks,
      timeLimitMinutes: assessment.timeLimitMinutes,
      dueAt: assessment.dueAt,
      questionCount: assessment.questionCount,
      createdAt: assessment.createdAt,
      publishedAt: assessment.publishedAt,
    );
  }

  Future<Assessment> _requireOwnedAssessment(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue assessmentId,
  ) async {
    final assessment = await Assessment.db.findById(session, assessmentId);
    if (assessment == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Assessment not found.',
      );
    }
    await _requireOwnedCourse(session, teacherAuthUserId, assessment.courseId);
    return assessment;
  }

  Future<Course> _requireOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    try {
      return await CourseService.requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
      );
    } on CourseException catch (e) {
      throw _mapCourseException(e);
    }
  }

  Future<Course> _requireCourseAccess(
    Session session,
    UuidValue authUserId,
    UuidValue courseId,
  ) async {
    try {
      return await CourseService.requireCourseAccess(
        session,
        authUserId,
        courseId,
      );
    } on CourseException catch (e) {
      throw _mapCourseException(e);
    }
  }

  AssessmentException _mapCourseException(CourseException e) {
    final reason = switch (e.reason) {
      CourseErrorReason.notFound => AssessmentErrorReason.notFound,
      CourseErrorReason.forbidden => AssessmentErrorReason.forbidden,
      CourseErrorReason.invalidInput => AssessmentErrorReason.invalidInput,
      _ => AssessmentErrorReason.invalidState,
    };
    return AssessmentException(reason: reason, message: e.message);
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    final trimmed = raw.trim();
    try {
      return UuidValue.withValidation(trimmed);
    } on FormatException {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
