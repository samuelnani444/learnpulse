import 'package:learnpulse_server/src/auth/app_scopes.dart';
import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given StudentProfile endpoint and RoleService',
    (sessionBuilder, endpoints) {
      late TestSessionBuilder unauthenticated;

      setUpAll(ensureTestAuthServices);

      setUp(() {
        unauthenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );
      });

      Future<AuthUserModel> createUser() async {
        final session = sessionBuilder.build();
        return AuthServices.instance.authUsers.create(session);
      }

      TestSessionBuilder sessionFor(AuthUserModel user) {
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            user.id.toString(),
            user.scopes,
          ),
        );
      }

      group('when unauthenticated', () {
        test(
          'rejects getCurrentUser, getMyProfile, completeProfile, and updateMyProfile',
          () async {
            final request = StudentProfileRequest(displayName: 'No Auth User');

            await expectLater(
              endpoints.studentProfile.getCurrentUser(unauthenticated),
              throwsA(isA<ServerpodUnauthenticatedException>()),
            );
            await expectLater(
              endpoints.studentProfile.getMyProfile(unauthenticated),
              throwsA(isA<ServerpodUnauthenticatedException>()),
            );
            await expectLater(
              endpoints.studentProfile.completeProfile(
                unauthenticated,
                request,
              ),
              throwsA(isA<ServerpodUnauthenticatedException>()),
            );
            await expectLater(
              endpoints.studentProfile.updateMyProfile(
                unauthenticated,
                request,
              ),
              throwsA(isA<ServerpodUnauthenticatedException>()),
            );
          },
        );
      });

      group('role provisioning and escalation protection', () {
        test(
          'assigns least-privileged student scope and app_user row on signup',
          () async {
            final session = sessionBuilder.build();
            final user = await createUser();

            expect(user.scopeNames, contains('student'));
            expect(user.scopeNames, isNot(contains('teacher')));
            expect(user.scopeNames, isNot(contains('admin')));

            final appUser = await AppUser.db.findFirstRow(
              session,
              where: (t) => t.authUserId.equals(user.id),
            );
            expect(appUser, isNotNull);
            expect(appUser!.role, AppRole.student);
          },
        );

        test(
          'fails closed to student when conflicting role scopes are passed internally',
          () async {
            final session = sessionBuilder.build();
            final user = await AuthServices.instance.authUsers.create(
              session,
              scopes: {AppScopes.student, AppScopes.admin},
            );

            expect(user.scopeNames, equals({'student'}));

            final appUser = await AppUser.db.findFirstRow(
              session,
              where: (t) => t.authUserId.equals(user.id),
            );
            expect(appUser!.role, AppRole.student);
          },
        );

        test(
          'RoleService.assignRole keeps app_user.role and AuthUser scopes synchronized',
          () async {
            final session = sessionBuilder.build();
            final user = await createUser();

            final result = await RoleService.assignRole(
              session,
              authUserId: user.id,
              role: AppRole.teacher,
            );

            expect(result.changed, isTrue);
            expect(result.appUser.role, AppRole.teacher);
            expect(result.removedScopes, contains('student'));

            final refreshed = await AuthServices.instance.authUsers.get(
              session,
              authUserId: user.id,
            );
            expect(refreshed.scopeNames, contains('teacher'));
            expect(refreshed.scopeNames, isNot(contains('student')));
          },
        );

        test(
          'blocks teacher accounts from student profile endpoints',
          () async {
            final session = sessionBuilder.build();
            final user = await createUser();
            await RoleService.assignRole(
              session,
              authUserId: user.id,
              role: AppRole.teacher,
            );
            final refreshed = await AuthServices.instance.authUsers.get(
              session,
              authUserId: user.id,
            );
            final teacherSession = sessionFor(refreshed);

            final state = await endpoints.studentProfile.getCurrentUser(
              teacherSession,
            );
            expect(state.role, AppRole.teacher);
            expect(state.onboardingComplete, isFalse);
            expect(state.studentProfile, isNull);

            final request = StudentProfileRequest(displayName: 'Teacher User');
            await expectLater(
              endpoints.studentProfile.getMyProfile(teacherSession),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.forbidden,
                ),
              ),
            );
            await expectLater(
              endpoints.studentProfile.completeProfile(teacherSession, request),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.forbidden,
                ),
              ),
            );
            await expectLater(
              endpoints.studentProfile.updateMyProfile(teacherSession, request),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.forbidden,
                ),
              ),
            );
          },
        );
      });

      group('student profile lifecycle and ownership isolation', () {
        test(
          'creates, retrieves, and updates own profile without altering role',
          () async {
            final session = sessionBuilder.build();
            final user = await createUser();
            final studentSession = sessionFor(user);

            final before = await endpoints.studentProfile.getCurrentUser(
              studentSession,
            );
            expect(before.role, AppRole.student);
            expect(before.onboardingComplete, isFalse);
            expect(before.studentProfile, isNull);

            await expectLater(
              endpoints.studentProfile.getMyProfile(studentSession),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.notFound,
                ),
              ),
            );

            final created = await endpoints.studentProfile.completeProfile(
              studentSession,
              StudentProfileRequest(
                displayName: '  Asha Rao  ',
                institution: '  State University  ',
                program: '  BSc Data Science  ',
                yearOfStudy: 2,
              ),
            );
            expect(created.displayName, 'Asha Rao');
            expect(created.institution, 'State University');
            expect(created.program, 'BSc Data Science');
            expect(created.yearOfStudy, 2);

            // Duplicate profile creation is rejected.
            await expectLater(
              endpoints.studentProfile.completeProfile(
                studentSession,
                StudentProfileRequest(displayName: 'Duplicate Name'),
              ),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.alreadyExists,
                ),
              ),
            );

            final fetched = await endpoints.studentProfile.getMyProfile(
              studentSession,
            );
            expect(fetched.displayName, 'Asha Rao');

            final updated = await endpoints.studentProfile.updateMyProfile(
              studentSession,
              StudentProfileRequest(
                displayName: 'Asha R.',
                institution: '   ',
                program: 'MSc Data Science',
                yearOfStudy: 5,
              ),
            );
            expect(updated.displayName, 'Asha R.');
            expect(updated.institution, isNull);
            expect(updated.program, 'MSc Data Science');
            expect(updated.yearOfStudy, 5);
            expect(updated.createdAt, equals(created.createdAt));

            // Role and auth scopes remain unchanged after profile updates.
            final appUser = await AppUser.db.findFirstRow(
              session,
              where: (t) => t.authUserId.equals(user.id),
            );
            expect(appUser!.role, AppRole.student);
            final refreshedAuthUser = await AuthServices.instance.authUsers.get(
              session,
              authUserId: user.id,
            );
            expect(refreshedAuthUser.scopeNames, equals({'student'}));
          },
        );

        test('isolates profiles between two authenticated students', () async {
          final studentA = await createUser();
          final studentB = await createUser();
          final sessionA = sessionFor(studentA);
          final sessionB = sessionFor(studentB);

          await endpoints.studentProfile.completeProfile(
            sessionA,
            StudentProfileRequest(displayName: 'Student Alpha'),
          );
          await endpoints.studentProfile.completeProfile(
            sessionB,
            StudentProfileRequest(displayName: 'Student Beta'),
          );

          await endpoints.studentProfile.updateMyProfile(
            sessionA,
            StudentProfileRequest(displayName: 'Student Alpha Updated'),
          );

          final profileA = await endpoints.studentProfile.getMyProfile(
            sessionA,
          );
          final profileB = await endpoints.studentProfile.getMyProfile(
            sessionB,
          );
          expect(profileA.displayName, 'Student Alpha Updated');
          expect(profileB.displayName, 'Student Beta');
        });

        test(
          'rejects invalid input with ProfileException.invalidInput',
          () async {
            final user = await createUser();
            final studentSession = sessionFor(user);

            await expectLater(
              endpoints.studentProfile.completeProfile(
                studentSession,
                StudentProfileRequest(displayName: 'A', yearOfStudy: 0),
              ),
              throwsA(
                isA<ProfileException>().having(
                  (e) => e.reason,
                  'reason',
                  ProfileErrorReason.invalidInput,
                ),
              ),
            );
          },
        );
      });
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
