import 'package:learnpulse_client/learnpulse_client.dart';

/// Abstraction over Serverpod's generated `teacherInvite.acceptInvite` RPC so
/// the teacher invitation flow can be unit/widget tested deterministically.
abstract interface class TeacherInviteGateway {
  /// Redeems a single-use, email-bound teacher invitation [token] for the
  /// currently authenticated user.
  Future<TeacherInviteAcceptanceDto> acceptInvite(String token);
}

/// Production [TeacherInviteGateway] backed by the generated Serverpod [Client].
class ServerpodTeacherInviteGateway implements TeacherInviteGateway {
  ServerpodTeacherInviteGateway(this._client);

  final Client _client;

  @override
  Future<TeacherInviteAcceptanceDto> acceptInvite(String token) {
    return _client.teacherInvite.acceptInvite(token);
  }
}
