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

/// Client-facing representation of the authenticated student's own profile.
abstract class StudentProfileDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentProfileDto._({
    required this.displayName,
    this.institution,
    this.program,
    this.yearOfStudy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StudentProfileDto({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StudentProfileDtoImpl;

  factory StudentProfileDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfileDto(
      displayName: jsonSerialization['displayName'] as String,
      institution: jsonSerialization['institution'] as String?,
      program: jsonSerialization['program'] as String?,
      yearOfStudy: jsonSerialization['yearOfStudy'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String displayName;

  String? institution;

  String? program;

  int? yearOfStudy;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [StudentProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfileDto copyWith({
    String? displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfileDto',
      'displayName': displayName,
      if (institution != null) 'institution': institution,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfileDto',
      'displayName': displayName,
      if (institution != null) 'institution': institution,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileDtoImpl extends StudentProfileDto {
  _StudentProfileDtoImpl({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         displayName: displayName,
         institution: institution,
         program: program,
         yearOfStudy: yearOfStudy,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentProfileDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentProfileDto copyWith({
    String? displayName,
    Object? institution = _Undefined,
    Object? program = _Undefined,
    Object? yearOfStudy = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentProfileDto(
      displayName: displayName ?? this.displayName,
      institution: institution is String? ? institution : this.institution,
      program: program is String? ? program : this.program,
      yearOfStudy: yearOfStudy is int? ? yearOfStudy : this.yearOfStudy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
