import 'dart:convert';

import 'package:learnpulse_server/src/assessments/assessment_service.dart';
import 'package:learnpulse_server/src/assessments/question_generation_service.dart';
import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/concepts/fake_llm_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Assessment and Mastery end-to-end flow',
    (sessionBuilder, endpoints) {
      setUpAll(ensureTestAuthServices);

      Future<AuthUserModel> createUser({AppRole role = AppRole.student}) async {
        final session = sessionBuilder.build();
        final user = await AuthServices.instance.authUsers.create(session);
        if (role != AppRole.student) {
          await RoleService.assignRole(
            session,
            authUserId: user.id,
            role: role,
          );
          return AuthServices.instance.authUsers.get(
            session,
            authUserId: user.id,
          );
        }
        return user;
      }

      TestSessionBuilder sessionFor(AuthUserModel user) {
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            user.id.toString(),
            user.scopes,
          ),
        );
      }

      test(
        'generates grounded draft, hides answers before submit, grades deterministically, updates mastery and dashboard idempotently',
        () async {
          final session = sessionBuilder.build();
          final teacher = await createUser(role: AppRole.teacher);
          final studentA = await createUser();
          final studentB = await createUser();
          final sTeacher = sessionFor(teacher);
          final sA = sessionFor(studentA);
          final sB = sessionFor(studentB);

          final course = await endpoints.course.createCourse(
            sTeacher,
            CourseRequest(
              code: 'ALG401',
              title: 'Mastery Algorithms',
              instructorDisplayName: 'Prof. Euler',
            ),
          );
          await endpoints.course.publishCourse(sTeacher, course.courseId, true);
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final doc = await CourseDocument.db.insertRow(
            session,
            CourseDocument(
              courseId: courseId,
              uploadedByAuthUserId: teacher.id,
              originalFileName: 'search.pdf',
              storagePath: 'courses/$courseId/docs/search-fixture.pdf',
              mimeType: 'application/pdf',
              fileSizeBytes: 512,
              sha256Hex: 'b' * 64,
              pageCount: 1,
              status: DocumentStatus.completed,
              processingAttempts: 1,
            ),
          );
          final chunk = await DocumentChunk.db.insertRow(
            session,
            DocumentChunk(
              documentId: doc.id!,
              courseId: courseId,
              chunkIndex: 0,
              startPage: 1,
              endPage: 1,
              extractedText: 'Binary search requires sorted input data.',
            ),
          );
          final concept = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              sourceDocumentId: doc.id,
              normalizedName: 'Binary Search',
              slug: 'binary-search',
              description: 'Logarithmic search over sorted sequences.',
              difficulty: DifficultyLevel.medium,
              status: ConceptStatus.approved,
              createdByAi: false,
            ),
          );
          await ConceptSourceReference.db.insertRow(
            session,
            ConceptSourceReference(
              conceptId: concept.id!,
              documentId: doc.id!,
              chunkId: chunk.id!,
              pageNumber: 1,
            ),
          );

          final fakeLlm = FakeLlmService()
            ..enqueueJson(
              jsonEncode({
                'questions': [
                  {
                    'conceptId': concept.id.toString(),
                    'sourceDocumentId': doc.id.toString(),
                    'sourceChunkId': chunk.id.toString(),
                    'sourcePageNumber': 1,
                    'type': 'multipleChoice',
                    'questionText': 'What ordering does binary search require?',
                    'difficulty': 'medium',
                    'marks': 2.0,
                    'explanation': 'Binary search requires sorted input.',
                    'options': [
                      {'optionText': 'Sorted order', 'isCorrect': true},
                      {'optionText': 'Random order', 'isCorrect': false},
                    ],
                  },
                  {
                    'conceptId': concept.id.toString(),
                    'sourceDocumentId': doc.id.toString(),
                    'sourceChunkId': chunk.id.toString(),
                    'sourcePageNumber': 1,
                    'type': 'trueFalse',
                    'questionText': 'Binary search works on unsorted lists.',
                    'difficulty': 'easy',
                    'marks': 1.0,
                    'explanation':
                        'Unsorted lists violate the halving invariant.',
                    'correctBooleanAnswer': false,
                  },
                ],
              }),
            );

          final assessmentService = AssessmentService(
            questionGenerator: QuestionGenerationService(
              llmServiceOverride: fakeLlm,
            ),
          );
          final draftDetail = await assessmentService.createGeneratedAssessment(
            session,
            teacherAuthUserId: teacher.id,
            courseId: courseId,
            type: AssessmentType.diagnostic,
            config: AssessmentGenerationConfig(
              title: 'Diagnostic 1',
              questionCount: 2,
            ),
          );
          final assessmentId = draftDetail.summary.assessmentId;

          // Draft hidden from enrolled student.
          await expectLater(
            endpoints.assessment.getAssessment(sA, assessmentId),
            throwsA(
              isA<AssessmentException>().having(
                (e) => e.reason,
                'reason',
                AssessmentErrorReason.forbidden,
              ),
            ),
          );

          await endpoints.assessment.publishAssessment(sTeacher, assessmentId);

          // Unenrolled student B rejected.
          await expectLater(
            endpoints.assessment.startAttempt(sB, assessmentId),
            throwsA(
              isA<AssessmentException>().having(
                (e) => e.reason,
                'reason',
                AssessmentErrorReason.forbidden,
              ),
            ),
          );

          // Student A starts attempt and gets student-safe DTOs.
          final attemptSession = await endpoints.assessment.startAttempt(
            sA,
            assessmentId,
          );
          final attemptId = attemptSession.attempt.attemptId;
          final mcqQ = attemptSession.assessment.questions.firstWhere(
            (q) => q.type == QuestionType.multipleChoice,
          );
          final correctOptId = draftDetail.questions
              .firstWhere((q) => q.questionId == mcqQ.questionId)
              .options
              .firstWhere((o) => o.isCorrect)
              .optionId;

          // Save only MCQ correctly; leave true/false unanswered.
          await endpoints.assessment.saveAnswer(
            sA,
            attemptId,
            mcqQ.questionId,
            SaveAnswerRequest(selectedOptionId: correctOptId),
          );

          // Result hidden before submission.
          await expectLater(
            endpoints.assessment.getAttemptResult(sA, attemptId),
            throwsA(
              isA<AssessmentException>().having(
                (e) => e.reason,
                'reason',
                AssessmentErrorReason.invalidState,
              ),
            ),
          );

          // Submit once & verify idempotency on second submit.
          final result1 = await endpoints.assessment.submitAssessment(
            sA,
            attemptId,
          );
          final result2 = await endpoints.assessment.submitAssessment(
            sA,
            attemptId,
          );
          expect(result1.attempt.status, AttemptStatus.submitted);
          expect(result1.attempt.gradingStatus, GradingStatus.graded);
          expect(result1.attempt.totalEarnedMarks, 2.0);
          expect(result1.attempt.totalMaxMarks, 3.0);
          expect(
            result2.attempt.percentageScore,
            result1.attempt.percentageScore,
          );

          // Cannot modify answer after submission.
          await expectLater(
            endpoints.assessment.saveAnswer(
              sA,
              attemptId,
              mcqQ.questionId,
              SaveAnswerRequest(selectedOptionId: correctOptId),
            ),
            throwsA(
              isA<AssessmentException>().having(
                (e) => e.reason,
                'reason',
                AssessmentErrorReason.invalidState,
              ),
            ),
          );

          // Only 1 MasterySnapshot created (no double-counting on duplicate submit).
          expect(
            await MasterySnapshot.db.count(
              session,
              where: (t) =>
                  t.studentAuthUserId.equals(studentA.id) &
                  t.conceptId.equals(concept.id!),
            ),
            1,
          );
          expect(await MasteryEvidenceInput.db.count(session), 2);

          // Student dashboard & learning progress reflect real mastery + activity.
          final summary = await endpoints.learningProgress.getMyMastery(sA);
          expect(summary.averageMasteryPercent, greaterThan(0));
          final trends = await endpoints.learningProgress.getProgressTrends(sA);
          expect(trends, hasLength(1));
          final dash = await endpoints.studentDashboard.getDashboard(sA);
          expect(
            dash.recentActivities.any(
              (a) => a.type == LearningActivityType.assessmentCompleted,
            ),
            isTrue,
          );
          expect(
            dash.upcomingAssessments.single.status,
            AssessmentScheduleStatus.completed,
          );

          // Student B cannot view student A's attempt result.
          await expectLater(
            endpoints.assessment.getAttemptResult(sB, attemptId),
            throwsA(
              isA<AssessmentException>().having(
                (e) => e.reason,
                'reason',
                AssessmentErrorReason.forbidden,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
