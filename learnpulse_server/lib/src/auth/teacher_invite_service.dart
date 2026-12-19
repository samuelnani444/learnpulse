import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'audit_log_service.dart';
import 'role_service.dart';
import 'teacher_invite_crypto.dart';

/// Trusted server-side lifecycle manager for single-use, email-bound teacher
/// invitations.
///
/// Security invariants:
/// - Only an authenticated [AppRole.admin] (verified against fresh DB state)
///   or an explicit server-side provisioning caller (`source: 'server_cli'`)
///   may issue or revoke invitations.
/// - Raw invitation tokens are never persisted in the database or logged.
/// - Accepting an invitation requires an authenticated Serverpod session with
///   a verified [EmailAccount] matching the invitation's normalized email.
/// - Role elevation always goes through [RoleService.assignRole] and hardcodes
///   [AppRole.teacher] (callers can never request an arbitrary role).
/// - Session/scope revocations are broadcast strictly after transaction commit.
abstract final class TeacherInviteService {
  static const String sourceAdminEndpoint = 'admin_endpoint';
  static const String sourceServerCli = 'server_cli';
  static const String sourceInviteAccept = 'teacher_invite_accept';

  static const Set<String> _trustedIssuanceSources = {
    sourceAdminEndpoint,
    sourceServerCli,
  };

  /// Issues a single-use, email-bound teacher invitation and returns the raw
  /// token strictly once for secure out-of-band delivery.
  static Future<TeacherInviteIssueResultDto> createInvite(
    Session session, {
    required String email,
    required String issuedBySource,
    UuidValue? issuedByAuthUserId,
    int? expiresInHours,
    String? note,
  }) async {
    if (!_trustedIssuanceSources.contains(issuedBySource)) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Unauthorized teacher invitation issuer.',
      );
    }
    if (issuedBySource == sourceAdminEndpoint && issuedByAuthUserId == null) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Administrator identity is required to issue invitations.',
      );
    }

    final normalizedEmail = _validateEmailOrThrow(email);
    final validHours = _validateExpiryOrThrow(expiresInHours);
    final validNote = _validateNoteOrThrow(note);

    // Reject non-admin callers before starting issuance work.
    if (issuedByAuthUserId != null) {
      await _requireAdminRole(
        session,
        actorAuthUserId: issuedByAuthUserId,
        actorSource: issuedBySource,
        action: 'teacher_invite.create_denied',
        targetId: normalizedEmail,
      );
    }

    final rawToken = TeacherInviteCrypto.generateRawToken();
    final tokenHash = TeacherInviteCrypto.hashToken(rawToken);
    final now = DateTime.now().toUtc();
    final expiresAt = now.add(Duration(hours: validHours));

    final created = await session.db.transaction((tx) async {
      if (issuedByAuthUserId != null) {
        final role = await RoleService.getVerifiedRole(
          session,
          issuedByAuthUserId,
          transaction: tx,
        );
        if (role != AppRole.admin) {
          throw TeacherInviteException(
            reason: TeacherInviteErrorReason.forbidden,
            message:
                'Only authorized administrators may issue teacher invites.',
          );
        }
      }

      // Mark any stale expired pending invites for this email as expired.
      final pendingForEmail = await TeacherInvite.db.find(
        session,
        where: (t) =>
            t.email.equals(normalizedEmail) &
            t.status.equals(TeacherInviteStatus.pending),
        transaction: tx,
        lockMode: LockMode.forUpdate,
        lockBehavior: LockBehavior.wait,
      );

      for (final existing in pendingForEmail) {
        if (!existing.expiresAt.toUtc().isAfter(now)) {
          await TeacherInvite.db.updateRow(
            session,
            existing.copyWith(
              status: TeacherInviteStatus.expired,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } else {
          throw TeacherInviteException(
            reason: TeacherInviteErrorReason.alreadyExists,
            message:
                'An active pending teacher invitation already exists for this email. Revoke it before issuing a new one.',
          );
        }
      }

      final invite = await TeacherInvite.db.insertRow(
        session,
        TeacherInvite(
          email: normalizedEmail,
          tokenHash: tokenHash,
          status: TeacherInviteStatus.pending,
          expiresAt: expiresAt,
          issuedByAuthUserId: issuedByAuthUserId,
          issuedBySource: issuedBySource,
          note: validNote,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AuditLogService.record(
        session,
        actorAuthUserId: issuedByAuthUserId,
        actorSource: issuedBySource,
        action: 'teacher_invite.created',
        targetEntity: 'teacher_invite',
        targetId: invite.id!.toString(),
        outcome: 'success',
        reason: 'expires_in_${validHours}h',
        transaction: tx,
      );

      return invite;
    });

    return TeacherInviteIssueResultDto(
      invite: _toSummaryDto(created),
      rawToken: rawToken,
    );
  }

  /// Revokes a pending invitation so it can never be accepted.
  static Future<TeacherInviteSummaryDto> revokeInvite(
    Session session, {
    required UuidValue inviteId,
    required String actorSource,
    UuidValue? actorAuthUserId,
  }) async {
    if (!_trustedIssuanceSources.contains(actorSource)) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Unauthorized teacher invitation revoker.',
      );
    }
    if (actorSource == sourceAdminEndpoint && actorAuthUserId == null) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Administrator identity is required to revoke invitations.',
      );
    }

    if (actorAuthUserId != null) {
      await _requireAdminRole(
        session,
        actorAuthUserId: actorAuthUserId,
        actorSource: actorSource,
        action: 'teacher_invite.revoke_denied',
        targetId: inviteId.toString(),
      );
    }

    final updated = await session.db.transaction((tx) async {
      if (actorAuthUserId != null) {
        final role = await RoleService.getVerifiedRole(
          session,
          actorAuthUserId,
          transaction: tx,
        );
        if (role != AppRole.admin) {
          throw TeacherInviteException(
            reason: TeacherInviteErrorReason.forbidden,
            message:
                'Only authorized administrators may revoke teacher invites.',
          );
        }
      }

      final existing = await TeacherInvite.db.findFirstRow(
        session,
        where: (t) => t.id.equals(inviteId),
        transaction: tx,
        lockMode: LockMode.forUpdate,
        lockBehavior: LockBehavior.wait,
      );
      if (existing == null) {
        throw TeacherInviteException(
          reason: TeacherInviteErrorReason.notFound,
          message: 'Teacher invitation not found.',
        );
      }
      if (existing.status == TeacherInviteStatus.accepted) {
        throw TeacherInviteException(
          reason: TeacherInviteErrorReason.invalidState,
          message: 'An accepted invitation cannot be revoked.',
        );
      }
      if (existing.status == TeacherInviteStatus.revoked) {
        throw TeacherInviteException(
          reason: TeacherInviteErrorReason.revoked,
          message: 'Teacher invitation has already been revoked.',
        );
      }

      final now = DateTime.now().toUtc();
      final revoked = await TeacherInvite.db.updateRow(
        session,
        existing.copyWith(
          status: TeacherInviteStatus.revoked,
          revokedByAuthUserId: actorAuthUserId,
          revokedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AuditLogService.record(
        session,
        actorAuthUserId: actorAuthUserId,
        actorSource: actorSource,
        action: 'teacher_invite.revoked',
        targetEntity: 'teacher_invite',
        targetId: inviteId.toString(),
        outcome: 'success',
        transaction: tx,
      );

      return revoked;
    });

    return _toSummaryDto(updated);
  }

  /// Lists invitation summaries for authorized administrators or server CLI
  /// inspection. Never returns token hashes or raw tokens.
  static Future<List<TeacherInviteSummaryDto>> listInvites(
    Session session, {
    required String actorSource,
    UuidValue? actorAuthUserId,
    TeacherInviteStatus? status,
    int limit = 50,
    int offset = 0,
  }) async {
    if (!_trustedIssuanceSources.contains(actorSource)) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Unauthorized teacher invitation listing.',
      );
    }
    if (actorSource == sourceAdminEndpoint && actorAuthUserId == null) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Administrator identity is required to list invitations.',
      );
    }
    if (actorAuthUserId != null) {
      await _requireAdminRole(
        session,
        actorAuthUserId: actorAuthUserId,
        actorSource: actorSource,
        action: 'teacher_invite.list_denied',
        targetId: 'teacher_invite',
      );
    }

    final safeLimit = limit.clamp(1, 100);
    final safeOffset = offset < 0 ? 0 : offset;

    final rows = await TeacherInvite.db.find(
      session,
      where: status == null ? null : (t) => t.status.equals(status),
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );
    return rows.map(_toSummaryDto).toList();
  }

  /// Atomically consumes a valid single-use, email-bound teacher invitation for
  /// an already OTP-authenticated user and assigns [AppRole.teacher] via
  /// [RoleService.assignRole].
  ///
  /// Rejection audit entries are persisted outside the rolled-back transaction
  /// so failed, replayed, expired, revoked, or email-mismatched attempts are
  /// durably recorded without storing raw tokens.
  static Future<TeacherInviteAcceptanceDto> acceptInvite(
    Session session, {
    required UuidValue authUserId,
    required String rawToken,
  }) async {
    final String validatedToken;
    try {
      validatedToken = TeacherInviteCrypto.validateRawToken(rawToken);
    } on FormatException {
      await AuditLogService.record(
        session,
        actorAuthUserId: authUserId,
        actorSource: sourceInviteAccept,
        action: 'teacher_invite.rejected',
        targetEntity: 'teacher_invite',
        targetId: 'unknown',
        outcome: 'denied',
        reason: 'malformed_token',
      );
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.invalidToken,
        message: 'Invalid teacher invitation token.',
      );
    }

    final tokenHash = TeacherInviteCrypto.hashToken(validatedToken);
    final now = DateTime.now().toUtc();

    TeacherInviteException? rejection;
    String? auditTargetId = 'unknown';
    String? auditReason;
    UuidValue? markExpiredInviteId;
    RoleAssignmentResult? roleResult;
    TeacherInvite? acceptedInvite;

    await session.db.transaction((tx) async {
      final emailAccount = await EmailAccount.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        transaction: tx,
      );

      final invite = await TeacherInvite.db.findFirstRow(
        session,
        where: (t) => t.tokenHash.equals(tokenHash),
        transaction: tx,
        lockMode: LockMode.forUpdate,
        lockBehavior: LockBehavior.wait,
      );

      if (invite == null ||
          !TeacherInviteCrypto.constantTimeEquals(
            invite.tokenHash,
            tokenHash,
          )) {
        auditReason = 'invalid_token';
        rejection = TeacherInviteException(
          reason: TeacherInviteErrorReason.invalidToken,
          message: 'Invalid teacher invitation token.',
        );
        return;
      }

      auditTargetId = invite.id!.toString();

      if (emailAccount == null) {
        auditReason = 'missing_verified_email';
        rejection = TeacherInviteException(
          reason: TeacherInviteErrorReason.emailMismatch,
          message:
              'A verified email account is required to accept a teacher invitation.',
        );
        return;
      }

      final eligibilityError =
          TeacherInviteCrypto.evaluateAcceptanceEligibility(
            statusName: invite.status.name,
            expiresAtUtc: invite.expiresAt,
            boundEmailNormalized: invite.email,
            authenticatedEmail: emailAccount.email,
            nowUtc: now,
          );

      if (eligibilityError != null) {
        auditReason = eligibilityError;
        if (eligibilityError == 'expired' &&
            invite.status == TeacherInviteStatus.pending) {
          markExpiredInviteId = invite.id;
        }
        rejection = switch (eligibilityError) {
          'revoked' => TeacherInviteException(
            reason: TeacherInviteErrorReason.revoked,
            message: 'This teacher invitation has been revoked.',
          ),
          'alreadyAccepted' => TeacherInviteException(
            reason: TeacherInviteErrorReason.alreadyAccepted,
            message: 'This teacher invitation has already been used.',
          ),
          'expired' => TeacherInviteException(
            reason: TeacherInviteErrorReason.expired,
            message: 'This teacher invitation has expired.',
          ),
          'emailMismatch' => TeacherInviteException(
            reason: TeacherInviteErrorReason.emailMismatch,
            message:
                'This invitation is bound to a different email address than your signed-in account.',
          ),
          _ => TeacherInviteException(
            reason: TeacherInviteErrorReason.invalidState,
            message: 'This teacher invitation cannot be accepted.',
          ),
        };
        return;
      }

      final currentRole = await RoleService.getVerifiedRole(
        session,
        authUserId,
        transaction: tx,
      );
      if (currentRole == AppRole.admin) {
        auditReason = 'caller_is_admin';
        rejection = TeacherInviteException(
          reason: TeacherInviteErrorReason.invalidState,
          message: 'Administrator accounts cannot accept teacher invitations.',
        );
        return;
      }
      if (currentRole == AppRole.teacher) {
        auditReason = 'caller_already_teacher';
        rejection = TeacherInviteException(
          reason: TeacherInviteErrorReason.invalidState,
          message: 'Your account already holds the teacher role.',
        );
        return;
      }

      acceptedInvite = await TeacherInvite.db.updateRow(
        session,
        invite.copyWith(
          status: TeacherInviteStatus.accepted,
          acceptedByAuthUserId: authUserId,
          acceptedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      roleResult = await RoleService.assignRole(
        session,
        authUserId: authUserId,
        role: AppRole.teacher,
        transaction: tx,
      );

      await AuditLogService.record(
        session,
        actorAuthUserId: authUserId,
        actorSource: sourceInviteAccept,
        action: 'teacher_invite.accepted',
        targetEntity: 'teacher_invite',
        targetId: invite.id!.toString(),
        outcome: 'success',
        transaction: tx,
      );

      await AuditLogService.record(
        session,
        actorAuthUserId: authUserId,
        actorSource: sourceInviteAccept,
        action: 'role.assigned',
        targetEntity: 'app_user',
        targetId: authUserId.toString(),
        outcome: 'success',
        reason: 'assigned_teacher_via_invite',
        transaction: tx,
      );
    });

    if (rejection != null) {
      if (markExpiredInviteId != null) {
        await session.db.transaction((tx) async {
          final current = await TeacherInvite.db.findFirstRow(
            session,
            where: (t) => t.id.equals(markExpiredInviteId!),
            transaction: tx,
            lockMode: LockMode.forUpdate,
            lockBehavior: LockBehavior.wait,
          );
          if (current != null &&
              current.status == TeacherInviteStatus.pending &&
              !current.expiresAt.toUtc().isAfter(now)) {
            await TeacherInvite.db.updateRow(
              session,
              current.copyWith(
                status: TeacherInviteStatus.expired,
                updatedAt: now,
              ),
              transaction: tx,
            );
          }
        });
      }

      await AuditLogService.record(
        session,
        actorAuthUserId: authUserId,
        actorSource: sourceInviteAccept,
        action: 'teacher_invite.rejected',
        targetEntity: 'teacher_invite',
        targetId: auditTargetId ?? 'unknown',
        outcome: 'denied',
        reason: auditReason,
      );
      throw rejection!;
    }

    final committedRole = roleResult!;
    final committedInvite = acceptedInvite!;

    // Broadcast revocations strictly after transaction commit so stale JWTs
    // carrying the old `student` scope are invalidated promptly.
    if (committedRole.changed) {
      await RoleService.broadcastRoleChangeRevocation(
        session,
        authUserId: authUserId,
        removedScopes: committedRole.removedScopes,
      );
    }

    return TeacherInviteAcceptanceDto(
      inviteId: committedInvite.id!.toString(),
      role: AppRole.teacher,
      acceptedAt: now,
      reauthenticationRequired: committedRole.changed,
    );
  }

  static Future<void> _requireAdminRole(
    Session session, {
    required UuidValue actorAuthUserId,
    required String actorSource,
    required String action,
    required String targetId,
  }) async {
    final role = await RoleService.getVerifiedRole(session, actorAuthUserId);
    if (role != AppRole.admin) {
      await AuditLogService.record(
        session,
        actorAuthUserId: actorAuthUserId,
        actorSource: actorSource,
        action: action,
        targetEntity: 'teacher_invite',
        targetId: targetId,
        outcome: 'denied',
        reason: 'caller_not_admin',
      );
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Only authorized administrators may manage teacher invites.',
      );
    }
  }

  static TeacherInviteSummaryDto _toSummaryDto(TeacherInvite row) {
    return TeacherInviteSummaryDto(
      inviteId: row.id!.toString(),
      email: row.email,
      status: row.status,
      expiresAt: row.expiresAt,
      issuedBySource: row.issuedBySource,
      acceptedAt: row.acceptedAt,
      revokedAt: row.revokedAt,
      createdAt: row.createdAt,
      note: row.note,
    );
  }

  static String _validateEmailOrThrow(String raw) {
    try {
      return TeacherInviteCrypto.normalizeAndValidateEmail(raw);
    } on FormatException catch (e) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  static int _validateExpiryOrThrow(int? hours) {
    try {
      return TeacherInviteCrypto.validateExpiresInHours(hours);
    } on FormatException catch (e) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  static String? _validateNoteOrThrow(String? note) {
    try {
      return TeacherInviteCrypto.validateNote(note);
    } on FormatException catch (e) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.invalidInput,
        message: e.message,
      );
    }
  }
}
