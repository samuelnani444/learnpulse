import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'app_scopes.dart';

/// Result returned from [RoleService.assignRole] so callers managing an outer
/// transaction can broadcast revocations only after commit.
typedef RoleAssignmentResult = ({
  AppUser appUser,
  Set<String> removedScopes,
  bool changed,
});

/// Server-only service managing LearnPulse application roles and keeping
/// `app_user.role` synchronized with Serverpod `AuthUser.scopeNames`.
///
/// This service is intentionally NOT exposed as an RPC endpoint.
abstract final class RoleService {
  /// Ensures an [AppUser] record exists for [authUserId], defaulting strictly
  /// to [AppRole.student] when absent (never auto-elevates).
  ///
  /// When [syncMissingScope] is true and the underlying [AuthUser] lacks any
  /// LearnPulse role scope, [AppScopes.student] is added transactionally.
  static Future<AppUser> getOrProvisionAppUser(
    Session session,
    UuidValue authUserId, {
    Transaction? transaction,
    bool syncMissingScope = true,
  }) async {
    return DatabaseUtil.runInTransactionOrSavepoint(
      session.db,
      transaction,
      (tx) async {
        final existing = await AppUser.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(authUserId),
          transaction: tx,
        );
        if (existing != null) {
          return existing;
        }

        final now = DateTime.now().toUtc();
        AppUser created;
        try {
          created = await AppUser.db.insertRow(
            session,
            AppUser(
              authUserId: authUserId,
              role: AppRole.student,
              createdAt: now,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } on DatabaseQueryException catch (e) {
          // Handle concurrent first-request race on the unique authUserId index.
          if (e.code != PgErrorCode.uniqueViolation) rethrow;
          final raced = await AppUser.db.findFirstRow(
            session,
            where: (t) => t.authUserId.equals(authUserId),
            transaction: tx,
          );
          if (raced == null) rethrow;
          return raced;
        }

        if (syncMissingScope) {
          final authUser = await AuthServices.instance.authUsers.get(
            session,
            authUserId: authUserId,
            transaction: tx,
          );
          final hasRoleScope = authUser.scopeNames.any(
            AppScopes.roleScopeNames.contains,
          );
          if (!hasRoleScope) {
            await AuthServices.instance.authUsers.update(
              session,
              authUserId: authUserId,
              scopes: AppScopes.replaceRoleScope(
                authUser.scopeNames,
                AppRole.student,
              ),
              transaction: tx,
            );
          }
        }

        return created;
      },
    );
  }

  /// Atomically assigns [role] to [authUserId] in both `app_user` and
  /// Serverpod `AuthUser.scopeNames`.
  ///
  /// When [transaction] is null, revocation messages are broadcast immediately
  /// after the internal transaction commits. When callers pass an outer
  /// [transaction], they must call [broadcastRoleChangeRevocation] only after
  /// that transaction commits successfully.
  static Future<RoleAssignmentResult> assignRole(
    Session session, {
    required UuidValue authUserId,
    required AppRole role,
    Transaction? transaction,
  }) async {
    final result = await DatabaseUtil.runInTransactionOrSavepoint(
      session.db,
      transaction,
      (tx) async {
        final authUser = await AuthServices.instance.authUsers.get(
          session,
          authUserId: authUserId,
          transaction: tx,
        );

        final existing = await AppUser.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(authUserId),
          transaction: tx,
        );

        final nextScopes = AppScopes.replaceRoleScope(
          authUser.scopeNames,
          role,
        );
        final nextScopeNames = nextScopes.map((s) => s.name).nonNulls.toSet();
        final removedScopes = authUser.scopeNames.difference(nextScopeNames);
        final scopesChanged =
            removedScopes.isNotEmpty ||
            nextScopeNames.difference(authUser.scopeNames).isNotEmpty;

        final now = DateTime.now().toUtc();
        final AppUser updatedAppUser;
        if (existing == null) {
          updatedAppUser = await AppUser.db.insertRow(
            session,
            AppUser(
              authUserId: authUserId,
              role: role,
              createdAt: now,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } else if (existing.role != role) {
          updatedAppUser = await AppUser.db.updateRow(
            session,
            existing.copyWith(
              role: role,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } else {
          updatedAppUser = existing;
        }

        if (scopesChanged) {
          await AuthServices.instance.authUsers.update(
            session,
            authUserId: authUserId,
            scopes: nextScopes,
            transaction: tx,
          );
        }

        final changed =
            existing == null || existing.role != role || scopesChanged;

        return (
          appUser: updatedAppUser,
          removedScopes: removedScopes,
          changed: changed,
        );
      },
    );

    // Broadcast revocations only after our own transaction has committed.
    if (transaction == null && result.changed) {
      await broadcastRoleChangeRevocation(
        session,
        authUserId: authUserId,
        removedScopes: result.removedScopes,
      );
    }

    return result;
  }

  /// Notifies Serverpod's [MessageCentral] (and Redis when enabled) so active
  /// sessions and streams pick up role/scope changes promptly.
  static Future<void> broadcastRoleChangeRevocation(
    Session session, {
    required UuidValue authUserId,
    required Set<String> removedScopes,
  }) async {
    final userIdentifier = authUserId.toString();
    if (removedScopes.isNotEmpty) {
      await session.messages.authenticationRevoked(
        userIdentifier,
        RevokedAuthenticationScope(scopes: removedScopes.toList()),
      );
    }
    await session.messages.authenticationRevoked(
      userIdentifier,
      RevokedAuthenticationUser(),
    );
  }

  /// Verifies that [authUserId] currently holds [AppRole.student] in the
  /// database so stale JWTs cannot bypass a role change.
  static Future<AppUser> requireStudentRole(
    Session session,
    UuidValue authUserId, {
    Transaction? transaction,
  }) async {
    final appUser = await getOrProvisionAppUser(
      session,
      authUserId,
      transaction: transaction,
    );
    if (appUser.role != AppRole.student) {
      throw ProfileException(
        reason: ProfileErrorReason.forbidden,
        message: 'This action is restricted to student accounts.',
      );
    }
    return appUser;
  }

  /// Returns the persisted [AppUser] role record for [authUserId] so callers
  /// enforce authorization against fresh database state rather than stale JWTs.
  static Future<AppRole> getVerifiedRole(
    Session session,
    UuidValue authUserId, {
    Transaction? transaction,
  }) async {
    final appUser = await getOrProvisionAppUser(
      session,
      authUserId,
      transaction: transaction,
    );
    return appUser.role;
  }
}
