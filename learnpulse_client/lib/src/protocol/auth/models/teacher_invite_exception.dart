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
import '../../auth/models/teacher_invite_error_reason.dart' as _is7oviz1;

/// Typed exception returned for teacher invitation validation, state, or authorization errors.
abstract class TeacherInviteException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  TeacherInviteException._({
    required this.reason,
    required this.message,
  });

  factory TeacherInviteException({
    required _is7oviz1.TeacherInviteErrorReason reason,
    required String message,
  }) = _TeacherInviteExceptionImpl;

  factory TeacherInviteException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherInviteException(
      reason: _is7oviz1.TeacherInviteErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _is7oviz1.TeacherInviteErrorReason reason;

  String message;

  /// Returns a shallow copy of this [TeacherInviteException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherInviteException copyWith({
    _is7oviz1.TeacherInviteErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherInviteException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherInviteException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'TeacherInviteException(reason: $reason, message: $message)';
  }
}

class _TeacherInviteExceptionImpl extends TeacherInviteException {
  _TeacherInviteExceptionImpl({
    required _is7oviz1.TeacherInviteErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [TeacherInviteException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherInviteException copyWith({
    _is7oviz1.TeacherInviteErrorReason? reason,
    String? message,
  }) {
    return TeacherInviteException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
