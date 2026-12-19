import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Milestone 7 Learning Recovery and Teacher Interventions',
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
        'supports study budget, task status lifecycle, teacher interventions, exact preservation without duplicate evidence, and strict auth/IDOR checks',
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

          await endpoints.studentProfile.completeProfile(
            sA,
            StudentProfileRequest(displayName: 'Asha Student'),
          );

          // Default daily study budget = 60, updateable within 10..240.
          final defaultBudget = await endpoints.recoveryPlan.getMyStudyBudget(
            sA,
          );
          expect(defaultBudget.dailyStudyBudgetMinutes, 60);
          final updatedBudget = await endpoints.recoveryPlan
              .updateMyStudyBudget(sA, 45);
          expect(updatedBudget.dailyStudyBudgetMinutes, 45);
          await expectLater(
            () => endpoints.recoveryPlan.updateMyStudyBudget(sA, 5),
            throwsA(isA<RecoveryException>()),
          );

          final course = await endpoints.course.createCourse(
            sTeacherA,
            CourseRequest(
              code: 'M7CS101',
              title: 'Recovery Foundations',
              instructorDisplayName: 'Prof. Lovelace',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final enrollmentA = (await CourseEnrollment.db.findFirstRow(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.equals(studentA.id),
          ))!;
          final enrollmentAId = enrollmentA.id!.toString();

          final cond = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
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
              description: 'Iteration',
              difficulty: DifficultyLevel.medium,
              status: ConceptStatus.approved,
            ),
          );

          // Assigning intervention with NO active recovery plan fails cleanly (never fabricates plan/gap).
          await expectLater(
            () => endpoints.teacherRecovery.assignIntervention(
              sTeacherA,
              course.courseId,
              enrollmentAId,
              AssignInterventionRequest(
                conceptId: cond.id!.toString(),
                activityType: RecoveryActivityType.conceptReview,
                title: 'Extra branching drill',
                description: 'Walk through three nested if examples.',
                instructions: 'Trace inputs and document branch outcomes.',
                priority: RecommendationPriority.high,
                estimatedMinutes: 20,
              ),
            ),
            throwsA(
              isA<RecoveryException>().having(
                (e) => e.reason,
                'reason',
                RecoveryErrorReason.invalidState,
              ),
            ),
          );

          // Seed weak mastery -> student generates real active recovery plan.
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: cond.id!,
              masteryPercent: 30.0,
              confidence: 0.70,
              band: MasteryBand.critical,
              evidenceCount: 4,
              totalEvidenceWeight: 4.0,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );
          final plan1 = (await endpoints.recoveryPlan.generateMyRecoveryPlan(
            sA,
            course.courseId,
          ))!;
          final firstActivity = plan1.activities.first;

          // Student status lifecycle: pending -> inProgress -> skipped -> pending -> completed.
          await endpoints.recoveryPlan.updateRecoveryActivityStatus(
            sA,
            firstActivity.activityId,
            UpdateRecoveryTaskRequest(
              status: RecoveryActivityStatus.inProgress,
            ),
          );
          await endpoints.recoveryPlan.updateRecoveryActivityStatus(
            sA,
            firstActivity.activityId,
            UpdateRecoveryTaskRequest(status: RecoveryActivityStatus.skipped),
          );
          await endpoints.recoveryPlan.updateRecoveryActivityStatus(
            sA,
            firstActivity.activityId,
            UpdateRecoveryTaskRequest(status: RecoveryActivityStatus.pending),
          );
          await endpoints.recoveryPlan.updateRecoveryActivityStatus(
            sA,
            firstActivity.activityId,
            UpdateRecoveryTaskRequest(status: RecoveryActivityStatus.completed),
          );
          // Reverting completed activity is rejected.
          await expectLater(
            () => endpoints.recoveryPlan.updateRecoveryActivityStatus(
              sA,
              firstActivity.activityId,
              UpdateRecoveryTaskRequest(status: RecoveryActivityStatus.pending),
            ),
            throwsA(isA<RecoveryException>()),
          );

          // Teacher assigns pinned intervention with note; duplicate rejected with alreadyExists.
          final interventionReq = AssignInterventionRequest(
            conceptId: cond.id!.toString(),
            activityType: RecoveryActivityType.conceptReview,
            title: 'Extra branching drill',
            description: 'Walk through three nested if examples.',
            instructions: 'Trace inputs and document branch outcomes.',
            priority: RecommendationPriority.high,
            estimatedMinutes: 25,
            isPinned: true,
            teacherNote: 'Focus on boolean short-circuiting.',
          );
          final assigned = await endpoints.teacherRecovery.assignIntervention(
            sTeacherA,
            course.courseId,
            enrollmentAId,
            interventionReq,
          );
          expect(assigned.isPinned, isTrue);
          expect(assigned.isTeacherAssigned, isTrue);
          await expectLater(
            () => endpoints.teacherRecovery.assignIntervention(
              sTeacherA,
              course.courseId,
              enrollmentAId,
              interventionReq,
            ),
            throwsA(
              isA<RecoveryException>().having(
                (e) => e.reason,
                'reason',
                RecoveryErrorReason.alreadyExists,
              ),
            ),
          );

          // Teacher pins first (already-completed) activity and adds plan note.
          final overridden = await endpoints.teacherRecovery
              .updateActivityOverride(
                sTeacherA,
                firstActivity.activityId,
                TeacherActivityOverrideRequest(
                  isPinned: true,
                  priority: RecommendationPriority.high,
                  teacherNote: 'Great work completing this review.',
                ),
              );
          expect(overridden.isPinned, isTrue);
          expect(overridden.status, RecoveryActivityStatus.completed);

          final notedPlan = await endpoints.teacherRecovery.updatePlanNote(
            sTeacherA,
            plan1.plan.planId,
            TeacherPlanNoteRequest(
              teacherNote: 'Check in during office hours.',
            ),
          );
          expect(notedPlan.teacherNote, 'Check in during office hours.');

          // Cohort pagination + real summed estimatedTotalMinutes on teacherDashboard.
          final cohort = await endpoints.teacherRecovery.getCohortRecoveryPlans(
            sTeacherA,
            course.courseId,
            page: 1,
            pageSize: 10,
            hasPinnedOrAssigned: true,
          );
          expect(cohort.totalCount, 1);
          expect(cohort.items.single.pinnedCount, 2);
          expect(cohort.items.single.teacherAssignedCount, 1);
          expect(cohort.items.single.hasTeacherNote, isTrue);

          final studentDetail = await endpoints.teacherDashboard
              .getStudentCourseProgress(
                sTeacherA,
                course.courseId,
                enrollmentAId,
              );
          final expectedMins =
              plan1.activities.fold<int>(0, (s, a) => s + a.estimatedMinutes) +
              25;
          expect(
            studentDetail.recoveryPlans.first.estimatedTotalMinutes,
            expectedMins,
          );

          // Cross-teacher and student-on-teacher IDOR rejected.
          await expectLater(
            () => endpoints.teacherRecovery.updateActivityOverride(
              sTeacherB,
              firstActivity.activityId,
              TeacherActivityOverrideRequest(isPinned: false),
            ),
            throwsA(isA<RecoveryException>()),
          );
          await expectLater(
            () => endpoints.teacherRecovery.updatePlanNote(
              sB,
              plan1.plan.planId,
              TeacherPlanNoteRequest(teacherNote: 'Tampered'),
            ),
            throwsA(isA<RecoveryException>()),
          );

          // New diagnosis triggers regeneration: pinned & teacher-assigned items
          // are carried forward at top with ZERO duplicated RecoveryActivityEvidence rows.
          final evidenceCountBefore = await RecoveryActivityEvidence.db.count(
            session,
          );
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: loops.id!,
              masteryPercent: 25.0,
              confidence: 0.70,
              band: MasteryBand.critical,
              evidenceCount: 4,
              totalEvidenceWeight: 4.0,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );
          final plan2 = (await endpoints.recoveryPlan.generateMyRecoveryPlan(
            sA,
            course.courseId,
          ))!;
          expect(plan2.plan.planId, isNot(plan1.plan.planId));
          expect(
            plan2.activities.where((a) => a.isPinned || a.isTeacherAssigned),
            hasLength(2),
          );
          expect(
            await RecoveryActivityEvidence.db.count(session),
            evidenceCountBefore,
          );

          // Historical superseded plan cannot be modified by teacher.
          await expectLater(
            () => endpoints.teacherRecovery.updatePlanNote(
              sTeacherA,
              plan1.plan.planId,
              TeacherPlanNoteRequest(teacherNote: 'Should fail on superseded'),
            ),
            throwsA(
              isA<RecoveryException>().having(
                (e) => e.reason,
                'reason',
                RecoveryErrorReason.invalidState,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
