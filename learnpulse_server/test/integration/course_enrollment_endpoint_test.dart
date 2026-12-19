import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Course and Enrollment endpoints',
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
        'rejects unauthenticated access to course and enrollment endpoints',
        () async {
          final unauth = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.unauthenticated(),
          );
          final request = CourseRequest(code: 'CS101', title: 'Algorithms');

          await expectLater(
            endpoints.course.listAvailableCourses(unauth),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            endpoints.course.createCourse(unauth, request),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            endpoints.enrollment.getMyEnrollments(unauth),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
        },
      );

      test(
        'enforces teacher ownership and prevents students creating courses',
        () async {
          final teacherA = await createUser(role: AppRole.teacher);
          final teacherB = await createUser(role: AppRole.teacher);
          final student = await createUser();
          final sTeacherA = sessionFor(teacherA);
          final sTeacherB = sessionFor(teacherB);
          final sStudent = sessionFor(student);

          // Students cannot create courses.
          await expectLater(
            endpoints.course.createCourse(
              sStudent,
              CourseRequest(code: 'CS101', title: 'Algorithms'),
            ),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );

          final created = await endpoints.course.createCourse(
            sTeacherA,
            CourseRequest(
              code: 'cs-101',
              title: 'Algorithms',
              description: 'Core algorithms course',
              instructorDisplayName: 'Prof. Ada',
            ),
          );
          expect(created.code, 'CS-101');
          expect(created.isPublished, isFalse);
          expect(created.instructorName, 'Prof. Ada');

          // Duplicate normalized course code is rejected.
          await expectLater(
            endpoints.course.createCourse(
              sTeacherB,
              CourseRequest(code: 'CS-101', title: 'Duplicate Code'),
            ),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.alreadyExists,
              ),
            ),
          );

          // Another teacher cannot modify or publish teacherA's course.
          await expectLater(
            endpoints.course.updateCourse(
              sTeacherB,
              created.courseId,
              CourseRequest(code: 'CS-101', title: 'Hijacked'),
            ),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );
          await expectLater(
            endpoints.course.publishCourse(sTeacherB, created.courseId, true),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );

          // Subject codes are unique per course.
          final subj = await endpoints.course.createSubject(
            sTeacherA,
            created.courseId,
            SubjectRequest(code: 'mod1', title: 'Sorting', sortOrder: 1),
          );
          expect(subj.code, 'MOD1');
          await expectLater(
            endpoints.course.createSubject(
              sTeacherA,
              created.courseId,
              SubjectRequest(code: 'MOD1', title: 'Duplicate Subject'),
            ),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.alreadyExists,
              ),
            ),
          );
        },
      );

      test(
        'supports open enrollment, blocks unpublished and duplicates, and enforces course access',
        () async {
          final teacher = await createUser(role: AppRole.teacher);
          final student = await createUser();
          final otherStudent = await createUser();
          final sTeacher = sessionFor(teacher);
          final sStudent = sessionFor(student);
          final sOther = sessionFor(otherStudent);

          final course = await endpoints.course.createCourse(
            sTeacher,
            CourseRequest(
              code: 'CS201',
              title: 'Data Structures',
              instructorDisplayName: 'Prof. Grace',
            ),
          );
          await endpoints.course.createSubject(
            sTeacher,
            course.courseId,
            SubjectRequest(code: 'TREES', title: 'Trees', sortOrder: 1),
          );

          // Unpublished course is hidden and cannot be enrolled in.
          expect(
            await endpoints.course.listAvailableCourses(sStudent),
            isEmpty,
          );
          await expectLater(
            endpoints.enrollment.enrollInCourse(sStudent, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.unpublished,
              ),
            ),
          );

          // Teachers cannot self-enroll through student enrollment endpoint.
          await endpoints.course.publishCourse(sTeacher, course.courseId, true);
          await expectLater(
            endpoints.enrollment.enrollInCourse(sTeacher, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );

          // Student enrolls cleanly.
          final catalog = await endpoints.course.listAvailableCourses(sStudent);
          expect(catalog, hasLength(1));
          expect(catalog.single.isEnrolled, isFalse);

          final enrollment = await endpoints.enrollment.enrollInCourse(
            sStudent,
            course.courseId,
          );
          expect(enrollment.status, EnrollmentStatus.active);

          // Duplicate enrollment rejected.
          await expectLater(
            endpoints.enrollment.enrollInCourse(sStudent, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.alreadyExists,
              ),
            ),
          );

          // Enrolled student can view course details & subjects with truthful defaults.
          final myCourses = await endpoints.course.getMyCourses(sStudent);
          expect(myCourses, hasLength(1));
          expect(myCourses.single.masteryBand, MasteryBand.unassessed);
          expect(myCourses.single.completionPercent, 0.0);

          final details = await endpoints.course.getCourseDetails(
            sStudent,
            course.courseId,
          );
          expect(details.course.code, 'CS201');
          expect(details.conceptHighlights, isEmpty);

          final subjects = await endpoints.course.getCourseSubjects(
            sStudent,
            course.courseId,
          );
          expect(subjects.map((s) => s.code), ['TREES']);

          // Unenrolled student cannot access restricted course details/subjects.
          await expectLater(
            endpoints.course.getCourseDetails(sOther, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );
          await expectLater(
            endpoints.course.getCourseSubjects(sOther, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );

          // Withdraw and verify access is revoked, then re-enroll safely.
          final withdrawn = await endpoints.enrollment.withdrawFromCourse(
            sStudent,
            course.courseId,
          );
          expect(withdrawn.status, EnrollmentStatus.withdrawn);
          await expectLater(
            endpoints.course.getCourseDetails(sStudent, course.courseId),
            throwsA(
              isA<CourseException>().having(
                (e) => e.reason,
                'reason',
                CourseErrorReason.forbidden,
              ),
            ),
          );

          final reEnrolled = await endpoints.enrollment.enrollInCourse(
            sStudent,
            course.courseId,
          );
          expect(reEnrolled.status, EnrollmentStatus.active);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
