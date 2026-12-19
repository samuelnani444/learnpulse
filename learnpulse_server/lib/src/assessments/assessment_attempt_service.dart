import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../diagnosis/knowledge_gap_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_service.dart';
import 'assessment_service.dart';

/// Service managing student assessment attempts, safe answer persistence,
/// idempotent atomic submission, and server-side grading hooks.
class AssessmentAttemptService {
  final AssessmentService assessmentService;

  const AssessmentAttemptService({
    this.assessmentService = const AssessmentService(),
  });

  static const AssessmentAttemptService instance = AssessmentAttemptService();

  /// Starts a new attempt for an enrolled student on a published assessment,
  /// or resumes the existing in-progress attempt.
  Future<AttemptSessionDto> startAttempt(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue assessmentId,
  }) async {
    await _requireStudent(session, studentAuthUserId);

    final assessment = await Assessment.db.findById(session, assessmentId);
    if (assessment == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Assessment not found.',
      );
    }
    if (assessment.status != AssessmentStatus.published) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'This assessment is not published.',
      );
    }
    await _requireCourseAccess(session, studentAuthUserId, assessment.courseId);

    // Prevent cross-student access to personalized reassessment assessments.
    if (assessment.type == AssessmentType.reassessment) {
      final ownedSession = await ReassessmentSession.db.findFirstRow(
        session,
        where: (t) =>
            t.assessmentId.equals(assessmentId) &
            t.studentAuthUserId.equals(studentAuthUserId),
      );
      if (ownedSession == null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.forbidden,
          message: 'You are not authorized to attempt this reassessment.',
        );
      }
    }

    final existing = await AssessmentAttempt.db.findFirstRow(
      session,
      where: (t) =>
          t.assessmentId.equals(assessmentId) &
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(AttemptStatus.inProgress),
    );

    final now = DateTime.now().toUtc();
    final attempt =
        existing ??
        await AssessmentAttempt.db.insertRow(
          session,
          AssessmentAttempt(
            assessmentId: assessmentId,
            studentAuthUserId: studentAuthUserId,
            status: AttemptStatus.inProgress,
            gradingStatus: GradingStatus.pending,
            startedAt: now,
            createdAt: now,
          ),
        );

    final savedRows = await AttemptAnswer.db.find(
      session,
      where: (t) => t.attemptId.equals(attempt.id!),
    );
    final safeAssessment = await assessmentService.buildStudentAssessment(
      session,
      assessment,
    );

    return AttemptSessionDto(
      attempt: _toAttemptSummary(attempt, assessment),
      assessment: safeAssessment,
      savedAnswers: savedRows
          .map(
            (a) => SavedAnswerDto(
              questionId: a.questionId.toString(),
              selectedOptionId: a.selectedOptionId?.toString(),
              selectedBoolean: a.selectedBoolean,
              answeredAt: a.answeredAt,
            ),
          )
          .toList(),
    );
  }

  /// Saves a student's raw answer choice for a question inside an active attempt.
  ///
  /// Never accepts correctness flags or awarded marks.
  Future<SavedAnswerDto> saveAnswer(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue attemptId,
    required UuidValue questionId,
    required SaveAnswerRequest request,
  }) async {
    await _requireStudent(session, studentAuthUserId);

    final attempt = await AssessmentAttempt.db.findById(session, attemptId);
    if (attempt == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Attempt not found.',
      );
    }
    if (attempt.studentAuthUserId != studentAuthUserId) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'You are not authorized to modify this attempt.',
      );
    }
    if (attempt.status != AttemptStatus.inProgress) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'Cannot modify answers after submission.',
      );
    }

    final link = await AssessmentQuestion.db.findFirstRow(
      session,
      where: (t) =>
          t.assessmentId.equals(attempt.assessmentId) &
          t.questionId.equals(questionId),
    );
    if (link == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidInput,
        message: 'Question does not belong to this assessment.',
      );
    }

    final question = await Question.db.findById(session, questionId);
    if (question == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Question not found.',
      );
    }

    UuidValue? validatedOptionId;
    bool? validatedBoolean;

    if (question.type == QuestionType.multipleChoice) {
      if (request.selectedBoolean != null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.invalidInput,
          message: 'Multiple-choice questions require selectedOptionId.',
        );
      }
      if (request.selectedOptionId != null) {
        try {
          validatedOptionId = UuidValue.withValidation(
            request.selectedOptionId!.trim(),
          );
        } on FormatException {
          throw AssessmentException(
            reason: AssessmentErrorReason.invalidInput,
            message: 'selectedOptionId must be a valid UUID.',
          );
        }
        final option = await QuestionOption.db.findById(
          session,
          validatedOptionId,
        );
        if (option == null || option.questionId != questionId) {
          throw AssessmentException(
            reason: AssessmentErrorReason.invalidInput,
            message: 'Selected option does not belong to this question.',
          );
        }
      }
    } else {
      if (request.selectedOptionId != null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.invalidInput,
          message: 'True/false questions require selectedBoolean.',
        );
      }
      validatedBoolean = request.selectedBoolean;
    }

    final now = DateTime.now().toUtc();
    final existing = await AttemptAnswer.db.findFirstRow(
      session,
      where: (t) =>
          t.attemptId.equals(attemptId) & t.questionId.equals(questionId),
    );

    final AttemptAnswer saved;
    if (existing != null) {
      saved = await AttemptAnswer.db.updateRow(
        session,
        existing.copyWith(
          selectedOptionId: validatedOptionId,
          selectedBoolean: validatedBoolean,
          answeredAt: now,
        ),
      );
    } else {
      saved = await AttemptAnswer.db.insertRow(
        session,
        AttemptAnswer(
          attemptId: attemptId,
          questionId: questionId,
          selectedOptionId: validatedOptionId,
          selectedBoolean: validatedBoolean,
          answeredAt: now,
        ),
      );
    }

    return SavedAnswerDto(
      questionId: saved.questionId.toString(),
      selectedOptionId: saved.selectedOptionId?.toString(),
      selectedBoolean: saved.selectedBoolean,
      answeredAt: saved.answeredAt,
    );
  }

  /// Submits and deterministically grades an attempt atomically.
  ///
  /// Strictly idempotent: calling again on an already-submitted & graded
  /// attempt returns the persisted result without re-grading.
  Future<AttemptResultDto> submitAssessment(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue attemptId,
  }) async {
    await _requireStudent(session, studentAuthUserId);

    final resultAttempt = await session.db.transaction((tx) async {
      final attempt = await AssessmentAttempt.db.findById(
        session,
        attemptId,
        transaction: tx,
      );
      if (attempt == null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.notFound,
          message: 'Attempt not found.',
        );
      }
      if (attempt.studentAuthUserId != studentAuthUserId) {
        throw AssessmentException(
          reason: AssessmentErrorReason.forbidden,
          message: 'You are not authorized to submit this attempt.',
        );
      }

      final assessment = await Assessment.db.findById(
        session,
        attempt.assessmentId,
        transaction: tx,
      );
      if (assessment == null) {
        throw AssessmentException(
          reason: AssessmentErrorReason.notFound,
          message: 'Assessment not found.',
        );
      }

      if (attempt.status == AttemptStatus.submitted &&
          attempt.gradingStatus == GradingStatus.graded) {
        return (attempt: attempt, assessment: assessment, newlyGraded: false);
      }

      final links = await AssessmentQuestion.db.find(
        session,
        where: (t) => t.assessmentId.equals(assessment.id!),
        orderBy: (t) => t.questionOrder,
        transaction: tx,
      );
      final qIds = links.map((l) => l.questionId).toSet();
      final questions = qIds.isEmpty
          ? const <Question>[]
          : await Question.db.find(
              session,
              where: (t) => t.id.inSet(qIds),
              transaction: tx,
            );
      final qById = {for (final q in questions) q.id!: q};

      final options = qIds.isEmpty
          ? const <QuestionOption>[]
          : await QuestionOption.db.find(
              session,
              where: (t) => t.questionId.inSet(qIds),
              transaction: tx,
            );
      final correctOptionByQ = <UuidValue, UuidValue>{};
      for (final opt in options) {
        if (opt.isCorrect) {
          correctOptionByQ[opt.questionId] = opt.id!;
        }
      }

      final savedAnswers = await AttemptAnswer.db.find(
        session,
        where: (t) => t.attemptId.equals(attemptId),
        transaction: tx,
      );
      final answerByQ = {for (final a in savedAnswers) a.questionId: a};

      final now = DateTime.now().toUtc();
      var totalEarned = 0.0;
      var totalMax = 0.0;

      for (final link in links) {
        final q = qById[link.questionId];
        if (q == null) continue;
        totalMax += link.marks;

        final existingAnswer = answerByQ[q.id!];
        final bool isCorrect;
        if (existingAnswer == null) {
          isCorrect = false;
        } else if (q.type == QuestionType.multipleChoice) {
          final correctOptId = correctOptionByQ[q.id!];
          isCorrect =
              correctOptId != null &&
              existingAnswer.selectedOptionId == correctOptId;
        } else {
          isCorrect =
              q.correctBooleanAnswer != null &&
              existingAnswer.selectedBoolean == q.correctBooleanAnswer;
        }

        final awarded = isCorrect ? link.marks : 0.0;
        totalEarned += awarded;

        if (existingAnswer != null) {
          await AttemptAnswer.db.updateRow(
            session,
            existingAnswer.copyWith(
              isCorrect: isCorrect,
              awardedMarks: awarded,
              evaluatedAt: now,
            ),
            transaction: tx,
          );
        } else {
          await AttemptAnswer.db.insertRow(
            session,
            AttemptAnswer(
              attemptId: attemptId,
              questionId: q.id!,
              isCorrect: false,
              awardedMarks: 0.0,
              evaluatedAt: now,
            ),
            transaction: tx,
          );
        }
      }

      final percentage = totalMax > 0
          ? ((totalEarned / totalMax) * 100.0).clamp(0.0, 100.0)
          : 0.0;

      final gradedAttempt = await AssessmentAttempt.db.updateRow(
        session,
        attempt.copyWith(
          status: AttemptStatus.submitted,
          gradingStatus: GradingStatus.graded,
          submittedAt: now,
          totalEarnedMarks: totalEarned,
          totalMaxMarks: totalMax,
          percentageScore: percentage,
        ),
        transaction: tx,
      );

      // Recompute deterministic concept mastery inside the same transaction.
      final affectedConceptIds = questions
          .map((q) => q.conceptId)
          .whereType<UuidValue>()
          .toSet();
      final masteryUpdates = await MasteryService.recomputeForConcepts(
        session,
        transaction: tx,
        studentAuthUserId: studentAuthUserId,
        courseId: assessment.courseId,
        conceptIds: affectedConceptIds,
        asOf: now,
      );
      await KnowledgeGapService.recomputeInTransaction(
        session,
        transaction: tx,
        studentAuthUserId: studentAuthUserId,
        courseId: assessment.courseId,
        asOf: now,
      );

      final course = await Course.db.findById(
        session,
        assessment.courseId,
        transaction: tx,
      );
      final courseCode = course?.code ?? 'COURSE';

      await LearningActivity.db.insertRow(
        session,
        LearningActivity(
          studentAuthUserId: studentAuthUserId,
          courseId: assessment.courseId,
          type: LearningActivityType.assessmentCompleted,
          title: 'Completed ${assessment.title}',
          courseCode: courseCode,
          outcomeSummary:
              'Scored ${percentage.toStringAsFixed(0)}% (${totalEarned.toStringAsFixed(1)}/${totalMax.toStringAsFixed(1)})',
          occurredAt: now,
          sourceEntityType: 'assessment_attempt',
          sourceEntityId: gradedAttempt.id!.toString(),
        ),
        transaction: tx,
      );

      // Only emit masteryImproved when valid prior evidence shows an increase.
      final improvedCount = masteryUpdates
          .where((u) => u.genuinelyImproved)
          .length;
      if (improvedCount > 0) {
        await LearningActivity.db.insertRow(
          session,
          LearningActivity(
            studentAuthUserId: studentAuthUserId,
            courseId: assessment.courseId,
            type: LearningActivityType.masteryImproved,
            title: 'Mastery improved in $courseCode',
            courseCode: courseCode,
            outcomeSummary:
                '$improvedCount concept${improvedCount == 1 ? '' : 's'} increased mastery score',
            occurredAt: now,
            sourceEntityType: 'assessment_attempt',
            sourceEntityId: gradedAttempt.id!.toString(),
          ),
          transaction: tx,
        );
      }

      return (
        attempt: gradedAttempt,
        assessment: assessment,
        newlyGraded: true,
      );
    });

    return _buildAttemptResult(
      session,
      resultAttempt.attempt,
      resultAttempt.assessment,
    );
  }

  /// Lists the authenticated student's own attempts for an enrolled course.
  Future<List<AttemptSummaryDto>> getMyAttempts(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    await _requireCourseAccess(session, studentAuthUserId, courseId);

    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    if (assessments.isEmpty) return const [];
    final assessmentById = {for (final a in assessments) a.id!: a};

    final attempts = await AssessmentAttempt.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.assessmentId.inSet(assessmentById.keys.toSet()),
      orderBy: (t) => t.startedAt.desc(),
    );
    return attempts
        .map(
          (att) => _toAttemptSummary(att, assessmentById[att.assessmentId]!),
        )
        .toList();
  }

  /// Returns post-submission graded feedback for an attempt owner or course teacher.
  Future<AttemptResultDto> getAttemptResult(
    Session session, {
    required UuidValue authUserId,
    required UuidValue attemptId,
  }) async {
    final attempt = await AssessmentAttempt.db.findById(session, attemptId);
    if (attempt == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Attempt not found.',
      );
    }
    final assessment = await Assessment.db.findById(
      session,
      attempt.assessmentId,
    );
    if (assessment == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.notFound,
        message: 'Assessment not found.',
      );
    }

    final course = await Course.db.findById(session, assessment.courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher &&
        course != null &&
        course.instructorAuthUserId == authUserId;
    final isAttemptOwner = attempt.studentAuthUserId == authUserId;

    if (!isOwningTeacher && !isAttemptOwner) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'You are not authorized to view this attempt result.',
      );
    }
    if (attempt.status != AttemptStatus.submitted ||
        attempt.gradingStatus != GradingStatus.graded) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'Results are available only after submission and grading.',
      );
    }

    return _buildAttemptResult(session, attempt, assessment);
  }

  Future<AttemptResultDto> _buildAttemptResult(
    Session session,
    AssessmentAttempt attempt,
    Assessment assessment,
  ) async {
    final links = await AssessmentQuestion.db.find(
      session,
      where: (t) => t.assessmentId.equals(assessment.id!),
      orderBy: (t) => t.questionOrder,
    );
    final qIds = links.map((l) => l.questionId).toSet();
    final questions = qIds.isEmpty
        ? const <Question>[]
        : await Question.db.find(
            session,
            where: (t) => t.id.inSet(qIds),
          );
    final qById = {for (final q in questions) q.id!: q};

    final options = qIds.isEmpty
        ? const <QuestionOption>[]
        : await QuestionOption.db.find(
            session,
            where: (t) => t.questionId.inSet(qIds),
          );
    final correctOptionByQ = <UuidValue, UuidValue>{};
    for (final opt in options) {
      if (opt.isCorrect) correctOptionByQ[opt.questionId] = opt.id!;
    }

    final answers = await AttemptAnswer.db.find(
      session,
      where: (t) => t.attemptId.equals(attempt.id!),
    );
    final ansByQ = {for (final a in answers) a.questionId: a};

    final gradedDtos = <GradedAnswerDto>[];
    for (final link in links) {
      final q = qById[link.questionId];
      if (q == null) continue;
      final ans = ansByQ[q.id!];
      gradedDtos.add(
        GradedAnswerDto(
          questionId: q.id!.toString(),
          conceptId: q.conceptId?.toString(),
          type: q.type,
          questionText: q.questionText,
          selectedOptionId: ans?.selectedOptionId?.toString(),
          selectedBoolean: ans?.selectedBoolean,
          isCorrect: ans?.isCorrect ?? false,
          awardedMarks: ans?.awardedMarks ?? 0.0,
          maxMarks: link.marks,
          explanation: q.explanation,
          correctOptionId: correctOptionByQ[q.id!]?.toString(),
          correctBooleanAnswer: q.correctBooleanAnswer,
        ),
      );
    }

    return AttemptResultDto(
      attempt: _toAttemptSummary(attempt, assessment),
      answers: gradedDtos,
    );
  }

  AttemptSummaryDto _toAttemptSummary(
    AssessmentAttempt attempt,
    Assessment assessment,
  ) {
    return AttemptSummaryDto(
      attemptId: attempt.id!.toString(),
      assessmentId: attempt.assessmentId.toString(),
      assessmentTitle: assessment.title,
      assessmentType: assessment.type,
      courseId: assessment.courseId.toString(),
      status: attempt.status,
      gradingStatus: attempt.gradingStatus,
      startedAt: attempt.startedAt,
      submittedAt: attempt.submittedAt,
      totalEarnedMarks: attempt.totalEarnedMarks,
      totalMaxMarks: attempt.totalMaxMarks,
      percentageScore: attempt.percentageScore,
    );
  }

  Future<void> _requireStudent(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.student) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'This action is restricted to student accounts.',
      );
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
      final reason = switch (e.reason) {
        CourseErrorReason.notFound => AssessmentErrorReason.notFound,
        CourseErrorReason.forbidden => AssessmentErrorReason.forbidden,
        CourseErrorReason.invalidInput => AssessmentErrorReason.invalidInput,
        _ => AssessmentErrorReason.invalidState,
      };
      throw AssessmentException(reason: reason, message: e.message);
    }
  }
}
