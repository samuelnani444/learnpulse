import 'package:learnpulse_server/src/assessments/question_generation_service.dart';
import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/concepts/fake_llm_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:learnpulse_server/src/reassessment/reassessment_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Reassessment and Improvement Analytics end-to-end flow',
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
        'creates fresh reassessment, grades idempotently, persists improvement delta, and isolates students',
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
              code: 'CS401',
              title: 'Reassessment Algorithms',
              instructorDisplayName: 'Prof. Dijkstra',
            ),
          );
          await endpoints.course.publishCourse(sTeacher, course.courseId, true);
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);
          await endpoints.enrollment.enrollInCourse(sB, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final doc = await CourseDocument.db.insertRow(
            session,
            CourseDocument(
              courseId: courseId,
              uploadedByAuthUserId: teacher.id,
              originalFileName: 'graphs.pdf',
              storagePath: 'courses/$courseId/docs/graphs.pdf',
              mimeType: 'application/pdf',
              fileSizeBytes: 512,
              sha256Hex: 'c' * 64,
              pageCount: 2,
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
              extractedText:
                  'BFS explores vertices level by level using a queue.',
            ),
          );
          final bfs = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              sourceDocumentId: doc.id,
              normalizedName: 'Breadth-First Search',
              slug: 'breadth-first-search',
              description: 'Level-order graph traversal',
              difficulty: DifficultyLevel.medium,
              status: ConceptStatus.approved,
            ),
          );
          await ConceptSourceReference.db.insertRow(
            session,
            ConceptSourceReference(
              conceptId: bfs.id!,
              documentId: doc.id!,
              chunkId: chunk.id!,
              pageNumber: 1,
              excerpt: 'BFS explores vertices level by level using a queue.',
            ),
          );

          // Baseline weak mastery snapshot.
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: bfs.id!,
              masteryPercent: 30.0,
              confidence: 0.65,
              band: MasteryBand.critical,
              evidenceCount: 3,
              totalEvidenceWeight: 3.5,
              formulaVersion: '1.0.0',
              isLatest: true,
              computedAt: DateTime.now().toUtc().subtract(
                const Duration(days: 1),
              ),
            ),
          );

          final fakeLlm = FakeLlmService()
            ..enqueueJson(
              '''
              {
                "questions": [
                  {
                    "conceptId": "${bfs.id}",
                    "sourceDocumentId": "${doc.id}",
                    "sourceChunkId": "${chunk.id}",
                    "sourcePageNumber": 1,
                    "type": "trueFalse",
                    "questionText": "True or false: BFS uses a queue to traverse vertices level by level.",
                    "difficulty": "medium",
                    "marks": 1.0,
                    "explanation": "BFS relies on FIFO ordering via a queue.",
                    "correctBooleanAnswer": true
                  }
                ]
              }
              ''',
            );

          final reDetail = await ReassessmentService.createMyReassessment(
            session,
            studentAuthUserId: studentA.id,
            courseId: courseId,
            questionGenerator: QuestionGenerationService(
              llmServiceOverride: fakeLlm,
            ),
          );
          expect(reDetail.summary.status, ReassessmentStatus.available);
          expect(reDetail.targetConceptNames, ['Breadth-First Search']);

          // Duplicate create returns same active session idempotently.
          final repeat = await ReassessmentService.createMyReassessment(
            session,
            studentAuthUserId: studentA.id,
            courseId: courseId,
            questionGenerator: QuestionGenerationService(
              llmServiceOverride: fakeLlm,
            ),
          );
          expect(
            repeat.summary.reassessmentId,
            reDetail.summary.reassessmentId,
          );

          // Student B cannot view or start Student A's reassessment.
          await expectLater(
            () => endpoints.reassessment.getMyReassessmentDetails(
              sB,
              reDetail.summary.reassessmentId,
            ),
            throwsA(isA<ReassessmentException>()),
          );
          await expectLater(
            () => endpoints.assessment.startAttempt(
              sB,
              reDetail.summary.assessmentId!,
            ),
            throwsA(isA<AssessmentException>()),
          );

          // Student A starts, answers correctly, submits twice (idempotent).
          final attemptSession = await endpoints.reassessment.startReassessment(
            sA,
            reDetail.summary.reassessmentId,
          );
          final qId = attemptSession.assessment.questions.first.questionId;
          await endpoints.assessment.saveAnswer(
            sA,
            attemptSession.attempt.attemptId,
            qId,
            SaveAnswerRequest(selectedBoolean: true),
          );
          final result1 = await endpoints.reassessment.submitReassessment(
            sA,
            attemptSession.attempt.attemptId,
          );
          final result2 = await endpoints.reassessment.submitReassessment(
            sA,
            attemptSession.attempt.attemptId,
          );
          expect(result1.attempt.attemptId, result2.attempt.attemptId);

          final impSummary = await endpoints.reassessment
              .getMyImprovementSummary(sA, course.courseId);
          expect(impSummary.completedReassessments, 1);
          expect(impSummary.measuredConceptCount, 1);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
