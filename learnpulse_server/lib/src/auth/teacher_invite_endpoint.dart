import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'teacher_invite_service.dart';

/// Authenticated endpoint allowing an OTP-verified user to redeem a single-use,
/// email-bound teacher invitation issued by an authorized administrator or
/// trusted server provisioning process.
///
/// Security notes:
/// - Does NOT expose invitation issuance, revocation, listing, or any arbitrary
///   role-assignment operation.
/// - Does NOT expose the reserved `admin` role.
/// - Caller identity is strictly derived from `session.authenticated.authUserId`.
class TeacherInviteEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Consumes a valid teacher invitation [token] bound to the caller's verified
  /// email address and assigns [AppRole.teacher] via [RoleService.assignRole].
  Future<TeacherInviteAcceptanceDto> acceptInvite(
    Session session,
    String token,
  ) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw TeacherInviteException(
        reason: TeacherInviteErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }

    return TeacherInviteService.acceptInvite(
      session,
      authUserId: authUserId,
      rawToken: token,
    );
  }
}
