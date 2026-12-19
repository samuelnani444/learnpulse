/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:learnpulse_server/src/generated/protocol.dart' as _i8cyh6qv;
import 'package:serverpod/serverpod.dart' as _is;
import '../../auth/models/teacher_invite_summary_dto.dart' as _i4loo6nv;

/// Server-only one-time result returned when a trusted mechanism issues a
/// teacher invitation.
///
/// Callers must deliver [rawToken] securely out-of-band and must never log or
/// persist it in plaintext.
abstract class TeacherInviteIssueResultDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TeacherInviteIssueResultDto._({
    required this.invite,
    required this.rawToken,
  });

  factory TeacherInviteIssueResultDto({
    required _i4loo6nv.TeacherInviteSummaryDto invite,
    required String rawToken,
  }) = _TeacherInviteIssueResultDtoImpl;

  factory TeacherInviteIssueResultDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherInviteIssueResultDto(
      invite: _i8cyh6qv.Protocol()
          .deserialize<_i4loo6nv.TeacherInviteSummaryDto>(
            jsonSerialization['invite'],
          ),
      rawToken: jsonSerialization['rawToken'] as String,
    );
  }

  _i4loo6nv.TeacherInviteSummaryDto invite;

  String rawToken;

  /// Returns a shallow copy of this [TeacherInviteIssueResultDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TeacherInviteIssueResultDto copyWith({
    _i4loo6nv.TeacherInviteSummaryDto? invite,
    String? rawToken,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherInviteIssueResultDto',
      'invite': invite.toJson(),
      'rawToken': rawToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TeacherInviteIssueResultDtoImpl extends TeacherInviteIssueResultDto {
  _TeacherInviteIssueResultDtoImpl({
    required _i4loo6nv.TeacherInviteSummaryDto invite,
    required String rawToken,
  }) : super._(
         invite: invite,
         rawToken: rawToken,
       );

  /// Returns a shallow copy of this [TeacherInviteIssueResultDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TeacherInviteIssueResultDto copyWith({
    _i4loo6nv.TeacherInviteSummaryDto? invite,
    String? rawToken,
  }) {
    return TeacherInviteIssueResultDto(
      invite: invite ?? this.invite.copyWith(),
      rawToken: rawToken ?? this.rawToken,
    );
  }
}
