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
import '../../courses/models/enrollment_status.dart' as _idksk2kv;

/// Client-facing representation of the authenticated student's enrollment.
///
/// Intentionally omits `studentAuthUserId`.
abstract class EnrollmentDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EnrollmentDto._({
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.instructorName,
    required this.status,
    required this.enrolledAt,
    required this.updatedAt,
  });

  factory EnrollmentDto({
    required String courseId,
    required String courseCode,
    required String courseTitle,
    required String instructorName,
    required _idksk2kv.EnrollmentStatus status,
    required DateTime enrolledAt,
    required DateTime updatedAt,
  }) = _EnrollmentDtoImpl;

  factory EnrollmentDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return EnrollmentDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      courseTitle: jsonSerialization['courseTitle'] as String,
      instructorName: jsonSerialization['instructorName'] as String,
      status: _idksk2kv.EnrollmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      enrolledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['enrolledAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String courseId;

  String courseCode;

  String courseTitle;

  String instructorName;

  _idksk2kv.EnrollmentStatus status;

  DateTime enrolledAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [EnrollmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EnrollmentDto copyWith({
    String? courseId,
    String? courseCode,
    String? courseTitle,
    String? instructorName,
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnrollmentDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'courseTitle': courseTitle,
      'instructorName': instructorName,
      'status': status.toJson(),
      'enrolledAt': enrolledAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnrollmentDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'courseTitle': courseTitle,
      'instructorName': instructorName,
      'status': status.toJson(),
      'enrolledAt': enrolledAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EnrollmentDtoImpl extends EnrollmentDto {
  _EnrollmentDtoImpl({
    required String courseId,
    required String courseCode,
    required String courseTitle,
    required String instructorName,
    required _idksk2kv.EnrollmentStatus status,
    required DateTime enrolledAt,
    required DateTime updatedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         courseTitle: courseTitle,
         instructorName: instructorName,
         status: status,
         enrolledAt: enrolledAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EnrollmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EnrollmentDto copyWith({
    String? courseId,
    String? courseCode,
    String? courseTitle,
    String? instructorName,
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  }) {
    return EnrollmentDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      courseTitle: courseTitle ?? this.courseTitle,
      instructorName: instructorName ?? this.instructorName,
      status: status ?? this.status,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
