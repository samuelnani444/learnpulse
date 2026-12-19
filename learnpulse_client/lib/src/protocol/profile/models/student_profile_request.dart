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

/// Input payload for creating or updating the authenticated student's profile.
///
/// Intentionally omits `id`, `authUserId`, `role`, and timestamps to prevent
/// mass-assignment and privilege escalation.
abstract class StudentProfileRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentProfileRequest._({
    required this.displayName,
    this.institution,
    this.program,
    this.yearOfStudy,
  });

  factory StudentProfileRequest({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
  }) = _StudentProfileRequestImpl;

  factory StudentProfileRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentProfileRequest(
      displayName: jsonSerialization['displayName'] as String,
      institution: jsonSerialization['institution'] as String?,
      program: jsonSerialization['program'] as String?,
      yearOfStudy: jsonSerialization['yearOfStudy'] as int?,
    );
  }

  String displayName;

  String? institution;

  String? program;

  int? yearOfStudy;

  /// Returns a shallow copy of this [StudentProfileRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfileRequest copyWith({
    String? displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfileRequest',
      'displayName': displayName,
      if (institution != null) 'institution': institution,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfileRequest',
      'displayName': displayName,
      if (institution != null) 'institution': institution,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileRequestImpl extends StudentProfileRequest {
  _StudentProfileRequestImpl({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
  }) : super._(
         displayName: displayName,
         institution: institution,
         program: program,
         yearOfStudy: yearOfStudy,
       );

  /// Returns a shallow copy of this [StudentProfileRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentProfileRequest copyWith({
    String? displayName,
    Object? institution = _Undefined,
    Object? program = _Undefined,
    Object? yearOfStudy = _Undefined,
  }) {
    return StudentProfileRequest(
      displayName: displayName ?? this.displayName,
      institution: institution is String? ? institution : this.institution,
      program: program is String? ? program : this.program,
      yearOfStudy: yearOfStudy is int? ? yearOfStudy : this.yearOfStudy,
    );
  }
}
