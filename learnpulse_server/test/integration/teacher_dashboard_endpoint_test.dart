import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given TeacherDashboard analytics endpoints',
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
        'aggregates real course/concept/student analytics while distinguishing unassessed students and enforcing ownership',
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
              code: 'MATH201',
              title: 'Linear Algebra',
              instructorDisplayName: 'Prof. Noether',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);
          await endpoints.enrollment.enrollInCourse(sB, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final concept = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              normalizedName: 'Eigenvalues',
              slug: 'eigenvalues',
              description: 'Characteristic roots of a matrix',
              difficulty: DifficultyLevel.hard,
              status: ConceptStatus.approved,
            ),
          );

          // Only student A has mastery evidence; student B remains unassessed.
          await MasterySnapshot.db.insertRow(
            session,
            MasterySnapshot(
              studentAuthUserId: studentA.id,
              courseId: courseId,
              conceptId: concept.id!,
              masteryPercent: 72.0,
              confidence: 0.70,
              band: MasteryBand.proficient,
              evidenceCount: 4,
              totalEvidenceWeight: 4.0,
              formulaVersion: '1.0.0',
              isLatest: true,
            ),
          );

          final courseStats = await endpoints.teacherDashboard
              .getCourseAnalytics(sTeacherA, course.courseId);
          expect(courseStats.enrolledStudentCount, 2);
          expect(courseStats.assessedStudentCount, 1);
          expect(courseStats.unassessedStudentCount, 1);
          expect(courseStats.averageMasteryPercent, 72.0);

          final conceptStats = await endpoints.teacherDashboard
              .getCourseConceptAnalytics(sTeacherA, course.courseId);
          expect(conceptStats.single.assessedStudentCount, 1);
          expect(conceptStats.single.unassessedStudentCount, 1);
          expect(conceptStats.single.averageMasteryPercent, 72.0);

          final page = await endpoints.teacherDashboard
              .getCourseStudentProgress(
                sTeacherA,
                course.courseId,
                page: 1,
                pageSize: 10,
              );
          expect(page.totalCount, 2);
          expect(
            page.items.any((s) => s.overallBand == MasteryBand.unassessed),
            isTrue,
          );

          // Student cannot access teacher dashboard.
          await expectLater(
            () => endpoints.teacherDashboard.getDashboardSummary(sA),
            throwsA(isA<TeacherAnalyticsException>()),
          );

          // Teacher B cannot access Teacher A's course.
          await expectLater(
            () => endpoints.teacherDashboard.getCourseAnalytics(
              sTeacherB,
              course.courseId,
            ),
            throwsA(isA<TeacherAnalyticsException>()),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
