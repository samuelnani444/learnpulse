import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given KnowledgeGap diagnosis endpoints',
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
        'diagnoses prerequisite-related gaps idempotently, resolves improved gaps, and enforces isolation',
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
              code: 'CS301',
              title: 'Data Structures',
              instructorDisplayName: 'Prof. Knuth',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final enrollmentA = await CourseEnrollment.db.findFirstRow(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.equals(studentA.id),
          );

          final cond = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              normalizedName: 'Conditionals',
              slug: 'conditionals',
              description: 'Branching logic',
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
          final draft = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              normalizedName: 'Draft Concept',
              slug: 'draft-concept',
              description: 'Not approved',
              difficulty: DifficultyLevel.hard,
              status: ConceptStatus.draft,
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

          final snapCond = await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: cond.id!,
              masteryPercent: 48.0,
              confidence: 0.70,
              band: MasteryBand.developing,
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
              masteryPercent: 28.0,
              confidence: 0.70,
              band: MasteryBand.critical,
              evidenceCount: 4,
              totalEvidenceWeight: 4.5,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );

          // Diagnose twice -> idempotent, zero duplicate open rows.
          final summary1 = await endpoints.knowledgeGap.diagnoseMyCourse(
            sA,
            course.courseId,
          );
          final summary2 = await endpoints.knowledgeGap.refreshDiagnosis(
            sA,
            course.courseId,
          );
          expect(summary1.activeGapCount, 2);
          expect(summary2.activeGapCount, 2);
          expect(summary2.prerequisiteRelatedCount, 1);

          final gaps = await endpoints.knowledgeGap.getMyKnowledgeGaps(
            sA,
            course.courseId,
          );
          expect(gaps, hasLength(2));
          final loopsGap = gaps.firstWhere(
            (g) => g.conceptId == loops.id!.toString(),
          );
          expect(loopsGap.isPrerequisiteRelated, isTrue);
          expect(
            loopsGap.prerequisiteLinks.single.prerequisiteConceptId,
            cond.id!.toString(),
          );

          // Draft concept must not be exposed in student diagnosis.
          await expectLater(
            () => endpoints.knowledgeGap.getMyConceptDiagnosis(
              sA,
              course.courseId,
              draft.id!.toString(),
            ),
            throwsA(isA<DiagnosisException>()),
          );

          // Non-enrolled student B is blocked.
          await expectLater(
            () =>
                endpoints.knowledgeGap.getMyKnowledgeGaps(sB, course.courseId),
            throwsA(isA<DiagnosisException>()),
          );

          // Teacher B does not own course A.
          await expectLater(
            () => endpoints.knowledgeGap.getTeacherCourseGapSummary(
              sTeacherB,
              course.courseId,
            ),
            throwsA(isA<DiagnosisException>()),
          );

          // Owning teacher A can inspect anonymized course summary and enrolled student.
          final teacherSummary = await endpoints.knowledgeGap
              .getTeacherCourseGapSummary(sTeacherA, course.courseId);
          expect(teacherSummary.enrolledStudentCount, 1);
          expect(teacherSummary.totalActiveGaps, 2);

          final teacherStudentGaps = await endpoints.knowledgeGap
              .getTeacherStudentGaps(
                sTeacherA,
                course.courseId,
                enrollmentA!.id!.toString(),
              );
          expect(teacherStudentGaps, hasLength(2));

          // Resolve Conditionals gap with new mastered evidence while preserving history.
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
              masteryPercent: 92.0,
              confidence: 0.85,
              band: MasteryBand.mastered,
              evidenceCount: 8,
              totalEvidenceWeight: 8.0,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );
          final refreshed = await endpoints.knowledgeGap.refreshDiagnosis(
            sA,
            course.courseId,
          );
          expect(refreshed.activeGapCount, 1);
          expect(refreshed.resolvedGapCount, 1);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
