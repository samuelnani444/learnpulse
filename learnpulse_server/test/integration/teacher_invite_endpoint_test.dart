import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/auth/teacher_invite_crypto.dart';
import 'package:learnpulse_server/src/auth/teacher_invite_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given TeacherInvite endpoint and provisioning service',
    (sessionBuilder, endpoints) {
      late TestSessionBuilder unauthenticated;

      setUpAll(ensureTestAuthServices);

      setUp(() {
        unauthenticated = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );
      });

      Future<AuthUserModel> createUser({
        String? email,
        AppRole role = AppRole.student,
      }) async {
        final session = sessionBuilder.build();
        var user = await AuthServices.instance.authUsers.create(session);
        if (email != null) {
          await EmailAccount.db.insertRow(
            session,
            EmailAccount(
              authUserId: user.id,
              email: email.trim().toLowerCase(),
              passwordHash: '',
              createdAt: DateTime.now().toUtc(),
            ),
          );
        }
        if (role != AppRole.student) {
          await RoleService.assignRole(
            session,
            authUserId: user.id,
            role: role,
          );
          user = await AuthServices.instance.authUsers.get(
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

      test('rejects unauthenticated acceptInvite calls', () async {
        await expectLater(
          endpoints.teacherInvite.acceptInvite(
            unauthenticated,
            TeacherInviteCrypto.generateRawToken(),
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test(
        'rejects unauthorized issuers and non-admin callers with audit logs',
        () async {
          final session = sessionBuilder.build();
          final student = await createUser(
            email: 'student.issuer@example.test',
          );
          final teacher = await createUser(
            email: 'teacher.issuer@example.test',
            role: AppRole.teacher,
          );

          await expectLater(
            TeacherInviteService.createInvite(
              session,
              email: 'target1@example.test',
              issuedBySource: 'public_client',
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.forbidden,
              ),
            ),
          );

          await expectLater(
            TeacherInviteService.createInvite(
              session,
              email: 'target2@example.test',
              issuedBySource: TeacherInviteService.sourceAdminEndpoint,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.forbidden,
              ),
            ),
          );

          for (final nonAdmin in [student, teacher]) {
            await expectLater(
              TeacherInviteService.createInvite(
                session,
                email: 'target3@example.test',
                issuedBySource: TeacherInviteService.sourceAdminEndpoint,
                issuedByAuthUserId: nonAdmin.id,
              ),
              throwsA(
                isA<TeacherInviteException>().having(
                  (e) => e.reason,
                  'reason',
                  TeacherInviteErrorReason.forbidden,
                ),
              ),
            );
          }

          final denials = await AuditLog.db.find(
            session,
            where: (t) =>
                t.action.equals('teacher_invite.create_denied') &
                t.outcome.equals('denied'),
          );
          expect(denials.length, greaterThanOrEqualTo(2));
        },
      );

      test(
        'stores hashed token only, assigns teacher atomically, and blocks replay',
        () async {
          final session = sessionBuilder.build();
          final admin = await createUser(
            email: 'admin.prov@example.test',
            role: AppRole.admin,
          );
          final invited = await createUser(email: 'faculty.new@example.test');
          final bystander = await createUser(
            email: 'student.stay@example.test',
          );

          final issued = await TeacherInviteService.createInvite(
            session,
            email: '  Faculty.New@Example.Test ',
            issuedBySource: TeacherInviteService.sourceAdminEndpoint,
            issuedByAuthUserId: admin.id,
            expiresInHours: 48,
            note: 'Integration test teacher invite',
          );

          expect(issued.invite.email, equals('faculty.new@example.test'));
          expect(issued.invite.status, equals(TeacherInviteStatus.pending));
          expect(issued.rawToken.length, greaterThanOrEqualTo(43));

          // Raw token must never be persisted.
          final stored = await TeacherInvite.db.findById(
            session,
            UuidValue.fromString(issued.invite.inviteId),
          );
          expect(stored, isNotNull);
          expect(stored!.tokenHash, isNot(equals(issued.rawToken)));
          expect(
            stored.tokenHash,
            equals(TeacherInviteCrypto.hashToken(issued.rawToken)),
          );

          // Duplicate active pending invite for the same email is rejected.
          await expectLater(
            TeacherInviteService.createInvite(
              session,
              email: 'faculty.new@example.test',
              issuedBySource: TeacherInviteService.sourceAdminEndpoint,
              issuedByAuthUserId: admin.id,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.alreadyExists,
              ),
            ),
          );

          // Accepted by matching OTP-verified email user.
          final accepted = await endpoints.teacherInvite.acceptInvite(
            sessionFor(invited),
            issued.rawToken,
          );
          expect(accepted.role, equals(AppRole.teacher));
          expect(accepted.reauthenticationRequired, isTrue);

          // app_user.role and AuthUser.scopeNames stay synchronized.
          final appUser = await AppUser.db.findFirstRow(
            session,
            where: (t) => t.authUserId.equals(invited.id),
          );
          final authUser = await AuthServices.instance.authUsers.get(
            session,
            authUserId: invited.id,
          );
          expect(appUser?.role, equals(AppRole.teacher));
          expect(authUser.scopeNames, contains('teacher'));
          expect(authUser.scopeNames, isNot(contains('student')));
          expect(authUser.scopeNames, isNot(contains('admin')));

          // Uninvited student remains strictly student.
          final bystanderRole = await RoleService.getVerifiedRole(
            session,
            bystander.id,
          );
          expect(bystanderRole, equals(AppRole.student));

          // Replaying the consumed token is rejected and audited.
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(invited),
              issued.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.alreadyAccepted,
              ),
            ),
          );

          final replayAudits = await AuditLog.db.find(
            session,
            where: (t) =>
                t.action.equals('teacher_invite.rejected') &
                t.reason.equals('alreadyAccepted'),
          );
          expect(replayAudits, isNotEmpty);
        },
      );

      test(
        'rejects email mismatch, missing email, revoked, expired, and admin callers',
        () async {
          final session = sessionBuilder.build();
          final admin = await createUser(
            email: 'admin.guard@example.test',
            role: AppRole.admin,
          );
          final wrongEmail = await createUser(email: 'other@example.test');
          final noEmail = await createUser();
          final intended = await createUser(email: 'intended@example.test');

          // Email mismatch & missing EmailAccount.
          final mismatchInvite = await TeacherInviteService.createInvite(
            session,
            email: 'intended@example.test',
            issuedBySource: TeacherInviteService.sourceServerCli,
          );

          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(wrongEmail),
              mismatchInvite.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.emailMismatch,
              ),
            ),
          );
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(noEmail),
              mismatchInvite.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.emailMismatch,
              ),
            ),
          );

          // Revoked invite cannot be accepted.
          final revokedSummary = await TeacherInviteService.revokeInvite(
            session,
            inviteId: UuidValue.fromString(mismatchInvite.invite.inviteId),
            actorSource: TeacherInviteService.sourceAdminEndpoint,
            actorAuthUserId: admin.id,
          );
          expect(revokedSummary.status, equals(TeacherInviteStatus.revoked));
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(intended),
              mismatchInvite.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.revoked,
              ),
            ),
          );

          // Expired invite is rejected and transitioned to expired.
          final expiredInvite = await TeacherInviteService.createInvite(
            session,
            email: 'intended@example.test',
            issuedBySource: TeacherInviteService.sourceServerCli,
          );
          final expiredRow = await TeacherInvite.db.findById(
            session,
            UuidValue.fromString(expiredInvite.invite.inviteId),
          );
          await TeacherInvite.db.updateRow(
            session,
            expiredRow!.copyWith(
              expiresAt: DateTime.now().toUtc().subtract(
                const Duration(minutes: 5),
              ),
            ),
          );
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(intended),
              expiredInvite.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.expired,
              ),
            ),
          );
          final reloadedExpired = await TeacherInvite.db.findById(
            session,
            expiredRow.id!,
          );
          expect(reloadedExpired?.status, equals(TeacherInviteStatus.expired));

          // Admin cannot accept a teacher invite (never silently demoted).
          final adminTargetInvite = await TeacherInviteService.createInvite(
            session,
            email: 'admin.guard@example.test',
            issuedBySource: TeacherInviteService.sourceServerCli,
          );
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(admin),
              adminTargetInvite.rawToken,
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.invalidState,
              ),
            ),
          );
          expect(
            await RoleService.getVerifiedRole(session, admin.id),
            equals(AppRole.admin),
          );

          // Intended user remains student after all rejections.
          expect(
            await RoleService.getVerifiedRole(session, intended.id),
            equals(AppRole.student),
          );

          // Malformed and unknown tokens return invalidToken without leaking info.
          await expectLater(
            endpoints.teacherInvite.acceptInvite(sessionFor(intended), 'short'),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.invalidToken,
              ),
            ),
          );
          await expectLater(
            endpoints.teacherInvite.acceptInvite(
              sessionFor(intended),
              TeacherInviteCrypto.generateRawToken(),
            ),
            throwsA(
              isA<TeacherInviteException>().having(
                (e) => e.reason,
                'reason',
                TeacherInviteErrorReason.invalidToken,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
