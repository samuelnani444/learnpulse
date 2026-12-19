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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../auth/models/app_role.dart' as _idtzlp0q;

/// Client-safe confirmation returned after accepting a valid teacher invitation.
abstract class TeacherInviteAcceptanceDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherInviteAcceptanceDto._({
    required this.inviteId,
    required this.role,
    required this.acceptedAt,
    required this.reauthenticationRequired,
  });

  factory TeacherInviteAcceptanceDto({
    required String inviteId,
    required _idtzlp0q.AppRole role,
    required DateTime acceptedAt,
    required bool reauthenticationRequired,
  }) = _TeacherInviteAcceptanceDtoImpl;

  factory TeacherInviteAcceptanceDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherInviteAcceptanceDto(
      inviteId: jsonSerialization['inviteId'] as String,
      role: _idtzlp0q.AppRole.fromJson((jsonSerialization['role'] as String)),
      acceptedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['acceptedAt'],
      ),
      reauthenticationRequired: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['reauthenticationRequired'],
      ),
    );
  }

  String inviteId;

  _idtzlp0q.AppRole role;

  DateTime acceptedAt;

  bool reauthenticationRequired;

  /// Returns a shallow copy of this [TeacherInviteAcceptanceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherInviteAcceptanceDto copyWith({
    String? inviteId,
    _idtzlp0q.AppRole? role,
    DateTime? acceptedAt,
    bool? reauthenticationRequired,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherInviteAcceptanceDto',
      'inviteId': inviteId,
      'role': role.toJson(),
      'acceptedAt': acceptedAt.toJson(),
      'reauthenticationRequired': reauthenticationRequired,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherInviteAcceptanceDto',
      'inviteId': inviteId,
      'role': role.toJson(),
      'acceptedAt': acceptedAt.toJson(),
      'reauthenticationRequired': reauthenticationRequired,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherInviteAcceptanceDtoImpl extends TeacherInviteAcceptanceDto {
  _TeacherInviteAcceptanceDtoImpl({
    required String inviteId,
    required _idtzlp0q.AppRole role,
    required DateTime acceptedAt,
    required bool reauthenticationRequired,
  }) : super._(
         inviteId: inviteId,
         role: role,
         acceptedAt: acceptedAt,
         reauthenticationRequired: reauthenticationRequired,
       );

  /// Returns a shallow copy of this [TeacherInviteAcceptanceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherInviteAcceptanceDto copyWith({
    String? inviteId,
    _idtzlp0q.AppRole? role,
    DateTime? acceptedAt,
    bool? reauthenticationRequired,
  }) {
    return TeacherInviteAcceptanceDto(
      inviteId: inviteId ?? this.inviteId,
      role: role ?? this.role,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      reauthenticationRequired:
          reauthenticationRequired ?? this.reauthenticationRequired,
    );
  }
}
