import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given StudentDashboard and LearningProgress endpoints',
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

      test('rejects unauthenticated access', () async {
        final unauth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.studentDashboard.getDashboard(unauth),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.studentDashboard.getRecentActivities(
            unauth,
            limit: 10,
            offset: 0,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.learningProgress.getMyMastery(unauth),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test(
        'rejects teacher access to student-only dashboard endpoints',
        () async {
          final teacher = await createUser(role: AppRole.teacher);
          final sTeacher = sessionFor(teacher);

          await expectLater(
            endpoints.studentDashboard.getDashboard(sTeacher),
            throwsA(
              isA<DashboardException>().having(
                (e) => e.reason,
                'reason',
                DashboardErrorReason.forbidden,
              ),
            ),
          );
          await expectLater(
            endpoints.learningProgress.getMyMastery(sTeacher),
            throwsA(
              isA<DashboardException>().having(
                (e) => e.reason,
                'reason',
                DashboardErrorReason.forbidden,
              ),
            ),
          );
        },
      );

      test(
        'returns truthful empty dashboard for a new student without enrollments',
        () async {
          final student = await createUser();
          final sStudent = sessionFor(student);

          final dashboard = await endpoints.studentDashboard.getDashboard(
            sStudent,
          );
          expect(dashboard.profile, isNull);
          expect(dashboard.enrolledCourses, isEmpty);
          expect(dashboard.overview.enrolledCoursesCount, 0);
          expect(dashboard.overview.overallBand, MasteryBand.unassessed);
          expect(dashboard.overview.overallProgressPercent, 0.0);
          expect(dashboard.overview.averageMasteryPercent, 0.0);
          expect(dashboard.overview.masteryDeltaPercent, 0.0);
          expect(dashboard.upcomingAssessments, isEmpty);
          expect(dashboard.recentActivities, isEmpty);
          expect(dashboard.weakConcepts, isEmpty);
          expect(dashboard.recommendations, isEmpty);
          expect(dashboard.progressTrends, isEmpty);
        },
      );

      test(
        'reflects real enrollments, paginates activities, and isolates students',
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
              code: 'DS101',
              title: 'Data Science Foundations',
              instructorDisplayName: 'Prof. Lin',
            ),
          );
          await endpoints.course.publishCourse(sTeacher, course.courseId, true);
          await endpoints.enrollment.enrollInCourse(sA, course.courseId);

          await endpoints.studentProfile.completeProfile(
            sA,
            StudentProfileRequest(displayName: 'Student A'),
          );

          final baseTime = DateTime.utc(2026, 12, 19, 10);
          for (var i = 0; i < 3; i++) {
            await LearningActivity.db.insertRow(
              session,
              LearningActivity(
                studentAuthUserId: studentA.id,
                type: LearningActivityType.lessonReviewed,
                title: 'Activity $i',
                courseCode: 'DS101',
                outcomeSummary: 'Reviewed section $i',
                occurredAt: baseTime.add(Duration(minutes: i)),
              ),
            );
          }
          await LearningActivity.db.insertRow(
            session,
            LearningActivity(
              studentAuthUserId: studentB.id,
              type: LearningActivityType.lessonReviewed,
              title: 'Private B Activity',
              courseCode: 'DS101',
              outcomeSummary: 'Should never appear for A',
              occurredAt: baseTime.add(const Duration(hours: 1)),
            ),
          );

          final dashA = await endpoints.studentDashboard.getDashboard(sA);
          expect(dashA.profile?.displayName, 'Student A');
          expect(dashA.enrolledCourses, hasLength(1));
          expect(dashA.overview.enrolledCoursesCount, 1);
          expect(dashA.overview.overallBand, MasteryBand.unassessed);

          final page1 = await endpoints.studentDashboard.getRecentActivities(
            sA,
            limit: 2,
            offset: 0,
          );
          expect(page1.items, hasLength(2));
          expect(page1.totalCount, 3);
          expect(page1.hasMore, isTrue);
          expect(page1.items.first.title, 'Activity 2');

          final page2 = await endpoints.studentDashboard.getRecentActivities(
            sA,
            limit: 2,
            offset: 2,
          );
          expect(page2.items, hasLength(1));
          expect(page2.hasMore, isFalse);
          expect(page2.items.single.title, 'Activity 0');

          // Student B sees only their own activity and zero enrollments.
          final dashB = await endpoints.studentDashboard.getDashboard(sB);
          expect(dashB.enrolledCourses, isEmpty);
          expect(dashB.recentActivities, hasLength(1));
          expect(dashB.recentActivities.single.title, 'Private B Activity');

          // Invalid pagination rejected.
          await expectLater(
            endpoints.studentDashboard.getRecentActivities(
              sA,
              limit: 0,
              offset: 0,
            ),
            throwsA(
              isA<DashboardException>().having(
                (e) => e.reason,
                'reason',
                DashboardErrorReason.invalidInput,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
