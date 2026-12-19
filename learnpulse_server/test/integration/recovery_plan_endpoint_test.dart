import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/concepts/fake_llm_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:learnpulse_server/src/recovery/recovery_guidance_service.dart';
import 'package:learnpulse_server/src/recovery/recovery_plan_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Personalized Recovery Planning end-to-end flow',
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
        'generates idempotent DAG-ordered plan, verifies practice completion, preserves superseded history, and enforces isolation',
        () async {
          final session = sessionBuilder.build();
          final teacherA = await createUser(role: AppRole.teacher);
          final teacherB = await createUser(role: AppRole.teacher);
          final studentA = await createUser();
          final studentB = await createUser();
          final sTeacherA = sessionFor(teacherA);
          final sTeacherB = sessionFor(teacherB);
          final sA = sessionFor(studentA);
          final sB = sessionFor(studentB);

          final course = await endpoints.course.createCourse(
            sTeacherA,
            CourseRequest(
              code: 'CS202',
              title: 'Core Programming',
              instructorDisplayName: 'Prof. Hopper',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final doc = await CourseDocument.db.insertRow(
            session,
            CourseDocument(
              courseId: courseId,
              uploadedByAuthUserId: teacherA.id,
              originalFileName: 'basics.pdf',
              storagePath: 'courses/$courseId/docs/basics.pdf',
              mimeType: 'application/pdf',
              fileSizeBytes: 512,
              sha256Hex: 'a' * 64,
              pageCount: 4,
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
              startPage: 2,
              endPage: 2,
              extractedText: 'Conditionals evaluate boolean expressions.',
            ),
          );
          final cond = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              sourceDocumentId: doc.id,
              normalizedName: 'Conditionals',
              slug: 'conditionals',
              description: 'Boolean branching',
              difficulty: DifficultyLevel.easy,
              status: ConceptStatus.approved,
            ),
          );
          final loops = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              normalizedName: 'Loops',
              slug: 'loops',
              description: 'Iteration structures',
              difficulty: DifficultyLevel.medium,
              status: ConceptStatus.approved,
            ),
          );
          await ConceptSourceReference.db.insertRow(
            session,
            ConceptSourceReference(
              conceptId: cond.id!,
              documentId: doc.id!,
              chunkId: chunk.id!,
              pageNumber: 2,
              excerpt: 'Conditionals evaluate boolean expressions.',
            ),
          );
          await ConceptPrerequisite.db.insertRow(
            session,
            ConceptPrerequisite(
              courseId: courseId,
              conceptId: loops.id!,
              prerequisiteConceptId: cond.id!,
            ),
          );

          // Published practice assessment linked to Conditionals.
          final practice = await Assessment.db.insertRow(
            session,
            Assessment(
              courseId: courseId,
              teacherAuthUserId: teacherA.id,
              title: 'Conditionals Practice',
              type: AssessmentType.practice,
              status: AssessmentStatus.published,
              totalMarks: 1.0,
              questionCount: 1,
            ),
          );
          final q = await Question.db.insertRow(
            session,
            Question(
              courseId: courseId,
              conceptId: cond.id,
              type: QuestionType.trueFalse,
              questionText: 'True or false: if checks a condition.',
              difficulty: DifficultyLevel.easy,
              marks: 1.0,
              correctBooleanAnswer: true,
              explanation: 'An if branch evaluates a boolean condition.',
              fingerprint: 'cond-tf-1',
            ),
          );
          await AssessmentQuestion.db.insertRow(
            session,
            AssessmentQuestion(
              assessmentId: practice.id!,
              questionId: q.id!,
              questionOrder: 1,
              marks: 1.0,
            ),
          );

          // No gaps yet -> null plan.
          final emptyPlan = await endpoints.recoveryPlan.generateMyRecoveryPlan(
            sA,
            course.courseId,
          );
          expect(emptyPlan, isNull);

          // Persist weak mastery snapshots -> generate plan with FakeLlmService.
          final snapCond = await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: cond.id!,
              masteryPercent: 30.0,
              confidence: 0.70,
              band: MasteryBand.critical,
              evidenceCount: 4,
              totalEvidenceWeight: 4.5,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: loops.id!,
              masteryPercent: 35.0,
              confidence: 0.70,
              band: MasteryBand.critical,
              evidenceCount: 4,
              totalEvidenceWeight: 4.5,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );

          final fakeLlm = FakeLlmService()
            ..enqueueJson(
              '{"guidance":[{"conceptId":"${cond.id}","explanation":"Conditionals select branches using boolean tests.","instructions":"Review page 2 and trace two examples."}]}',
            );
          final fakeGuidance = RecoveryGuidanceService(llmService: fakeLlm);
          final plan1 = await RecoveryPlanService.generateMyRecoveryPlan(
            session,
            studentAuthUserId: studentA.id,
            courseId: courseId,
            guidanceService: fakeGuidance,
          );
          expect(plan1, isNotNull);
          expect(plan1!.plan.aiEnriched, isTrue);
          expect(plan1.activities.first.conceptId, cond.id!.toString());

          // Idempotent repeat call returns same plan ID.
          final plan1Repeat = await endpoints.recoveryPlan
              .generateMyRecoveryPlan(sA, course.courseId);
          expect(plan1Repeat!.plan.planId, plan1.plan.planId);

          // Reading activity can be completed; practiceQuiz requires real attempt.
          final reading = plan1.activities.firstWhere(
            (a) => a.activityType == RecoveryActivityType.documentReading,
          );
          final prog1 = await endpoints.recoveryPlan.completeRecoveryActivity(
            sA,
            reading.activityId,
          );
          expect(prog1.completedActivityCount, 1);

          // Duplicate completion is idempotent.
          final prog1Dup = await endpoints.recoveryPlan
              .completeRecoveryActivity(
                sA,
                reading.activityId,
              );
          expect(prog1Dup.completedActivityCount, 1);

          final quizActivity = plan1.activities.firstWhere(
            (a) => a.activityType == RecoveryActivityType.practiceQuiz,
          );
          await expectLater(
            () => endpoints.recoveryPlan.completeRecoveryActivity(
              sA,
              quizActivity.activityId,
            ),
            throwsA(isA<RecoveryException>()),
          );

          // Insert submitted & graded attempt -> completion succeeds.
          await AssessmentAttempt.db.insertRow(
            session,
            AssessmentAttempt(
              assessmentId: practice.id!,
              studentAuthUserId: studentA.id,
              status: AttemptStatus.submitted,
              gradingStatus: GradingStatus.graded,
              submittedAt: DateTime.now().toUtc(),
              totalEarnedMarks: 1.0,
              totalMaxMarks: 1.0,
              percentageScore: 100.0,
            ),
          );
          final prog2 = await endpoints.recoveryPlan.completeRecoveryActivity(
            sA,
            quizActivity.activityId,
          );
          expect(prog2.completedActivityCount, 2);

          // Dashboard surfaces real recommendations & activeRecoveryTaskCount.
          final dash = await endpoints.studentDashboard.getDashboard(sA);
          expect(dash.recommendations, isNotEmpty);

          // Student B cannot access Student A's plan.
          await expectLater(
            () => endpoints.recoveryPlan.getRecoveryPlanDetails(
              sB,
              plan1.plan.planId,
            ),
            throwsA(isA<RecoveryException>()),
          );

          // Teacher B cannot access course A recovery summary; Teacher A can.
          await expectLater(
            () => endpoints.recoveryPlan.getTeacherRecoverySummary(
              sTeacherB,
              course.courseId,
            ),
            throwsA(isA<RecoveryException>()),
          );
          final teacherSum = await endpoints.recoveryPlan
              .getTeacherRecoverySummary(sTeacherA, course.courseId);
          expect(teacherSum.totalActivePlans, 1);
          expect(teacherSum.totalCompletedActivities, 2);

          // Updated diagnosis supersedes old plan without deleting history.
          await MasterySnapshot.db.updateRow(
            session,
            snapCond.copyWith(isLatest: false),
          );
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: cond.id!,
              masteryPercent: 90.0,
              confidence: 0.85,
              band: MasteryBand.mastered,
              evidenceCount: 8,
              totalEvidenceWeight: 8.0,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );
          final plan2 = await endpoints.recoveryPlan.generateMyRecoveryPlan(
            sA,
            course.courseId,
          );
          expect(plan2, isNotNull);
          expect(plan2!.plan.planId, isNot(plan1.plan.planId));

          final history = await endpoints.recoveryPlan.getMyRecoveryPlans(
            sA,
            course.courseId,
          );
          expect(history, hasLength(2));
          expect(
            history.any((p) => p.status == RecoveryPlanStatus.superseded),
            isTrue,
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
