import 'package:learnpulse_server/src/auth/app_scopes.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod_auth_idp_server/core.dart';

bool _testAuthInitialized = false;

/// Initializes [AuthServices] once per test isolate with dummy test-only keys
/// and the exact `authUsersConfig` provisioning hooks used by `lib/server.dart`.
///
/// Serverpod's `withServerpod` test harness constructs [Serverpod] directly
/// without running `lib/server.dart`, so integration tests relying on
/// `AuthServices.instance` must invoke this helper before creating users.
void ensureTestAuthServices() {
  if (_testAuthInitialized) return;
  AuthServices.set(
    tokenManagerBuilders: [
      JwtConfig(
        algorithm: JwtAlgorithm.hmacSha512(
          SecretKey(
            'learnpulse-ci-test-only-hmac-sha512-key-not-a-real-secret-012345',
          ),
        ),
        refreshTokenHashPepper: 'learnpulse-ci-test-only-refresh-pepper-2026',
      ),
    ],
    authUsersConfig: AuthUsersConfig(
      onBeforeAuthUserCreated:
          (session, scopes, blocked, {required transaction}) async {
            final nextScopeNames = scopes.map((s) => s.name).nonNulls.toSet();
            final matchingRoles = nextScopeNames
                .where(AppScopes.roleScopeNames.contains)
                .toSet();
            final effectiveScopes = matchingRoles.length == 1
                ? scopes
                : AppScopes.replaceRoleScope(nextScopeNames, AppRole.student);
            return (scopes: effectiveScopes, blocked: blocked);
          },
      onAfterAuthUserCreated:
          (session, authUser, {required transaction}) async {
            final now = DateTime.now().toUtc();
            await AppUser.db.insertRow(
              session,
              AppUser(
                authUserId: authUser.id,
                role: AppScopes.roleFromScopeNames(authUser.scopeNames),
                createdAt: now,
                updatedAt: now,
              ),
              transaction: transaction,
            );
          },
    ),
  );
  _testAuthInitialized = true;
}
