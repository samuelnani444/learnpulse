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
import 'package:serverpod/serverpod.dart' as _is;
import '../../auth/models/teacher_invite_status.dart' as _ihdqvcvs;

/// Server-only safe summary of a teacher invitation (never exposes tokens or hashes).
abstract class TeacherInviteSummaryDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TeacherInviteSummaryDto._({
    required this.inviteId,
    required this.email,
    required this.status,
    required this.expiresAt,
    required this.issuedBySource,
    this.acceptedAt,
    this.revokedAt,
    required this.createdAt,
    this.note,
  });

  factory TeacherInviteSummaryDto({
    required String inviteId,
    required String email,
    required _ihdqvcvs.TeacherInviteStatus status,
    required DateTime expiresAt,
    required String issuedBySource,
    DateTime? acceptedAt,
    DateTime? revokedAt,
    required DateTime createdAt,
    String? note,
  }) = _TeacherInviteSummaryDtoImpl;

  factory TeacherInviteSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherInviteSummaryDto(
      inviteId: jsonSerialization['inviteId'] as String,
      email: jsonSerialization['email'] as String,
      status: _ihdqvcvs.TeacherInviteStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      issuedBySource: jsonSerialization['issuedBySource'] as String,
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      revokedAt: jsonSerialization['revokedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['revokedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      note: jsonSerialization['note'] as String?,
    );
  }

  String inviteId;

  String email;

  _ihdqvcvs.TeacherInviteStatus status;

  DateTime expiresAt;

  String issuedBySource;

  DateTime? acceptedAt;

  DateTime? revokedAt;

  DateTime createdAt;

  String? note;

  /// Returns a shallow copy of this [TeacherInviteSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TeacherInviteSummaryDto copyWith({
    String? inviteId,
    String? email,
    _ihdqvcvs.TeacherInviteStatus? status,
    DateTime? expiresAt,
    String? issuedBySource,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? revokedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    String? note,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherInviteSummaryDto',
      'inviteId': inviteId,
      'email': email,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      'issuedBySource': issuedBySource,
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (revokedAt != null) 'revokedAt': revokedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      if (note != null) 'note': note,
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

class _Undefined {}

class _TeacherInviteSummaryDtoImpl extends TeacherInviteSummaryDto {
  _TeacherInviteSummaryDtoImpl({
    required String inviteId,
    required String email,
    required _ihdqvcvs.TeacherInviteStatus status,
    required DateTime expiresAt,
    required String issuedBySource,
    DateTime? acceptedAt,
    DateTime? revokedAt,
    required DateTime createdAt,
    String? note,
  }) : super._(
         inviteId: inviteId,
         email: email,
         status: status,
         expiresAt: expiresAt,
         issuedBySource: issuedBySource,
         acceptedAt: acceptedAt,
         revokedAt: revokedAt,
         createdAt: createdAt,
         note: note,
       );

  /// Returns a shallow copy of this [TeacherInviteSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TeacherInviteSummaryDto copyWith({
    String? inviteId,
    String? email,
    _ihdqvcvs.TeacherInviteStatus? status,
    DateTime? expiresAt,
    String? issuedBySource,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? revokedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    Object? note = _Undefined,
  }) {
    return TeacherInviteSummaryDto(
      inviteId: inviteId ?? this.inviteId,
      email: email ?? this.email,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      issuedBySource: issuedBySource ?? this.issuedBySource,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      revokedAt: revokedAt is _is.UndefinedSentinel
          ? this.revokedAt
          : revokedAt,
      createdAt: createdAt ?? this.createdAt,
      note: note is String? ? note : this.note,
    );
  }
}
