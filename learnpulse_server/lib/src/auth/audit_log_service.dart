import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Append-only server-only writer for security-relevant identity and role
/// provisioning events.
///
/// Callers must never pass raw tokens, passwords, OTP codes, or secrets into
/// [reason] or any other field.
abstract final class AuditLogService {
  static Future<AuditLog> record(
    Session session, {
    required UuidValue? actorAuthUserId,
    required String actorSource,
    required String action,
    required String targetEntity,
    required String targetId,
    required String outcome,
    String? reason,
    Transaction? transaction,
  }) {
    return AuditLog.db.insertRow(
      session,
      AuditLog(
        actorAuthUserId: actorAuthUserId,
        actorSource: actorSource,
        action: action,
        targetEntity: targetEntity,
        targetId: targetId,
        outcome: outcome,
        reason: reason,
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
  }
}
