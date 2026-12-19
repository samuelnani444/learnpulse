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

/// Anonymized per-concept knowledge gap counts for a teacher's course.
abstract class TeacherConceptGapStatDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherConceptGapStatDto._({
    required this.conceptId,
    required this.conceptName,
    required this.affectedStudentCount,
    required this.criticalCount,
    required this.highCount,
    required this.mediumCount,
    required this.lowCount,
    required this.prerequisiteRelatedCount,
  });

  factory TeacherConceptGapStatDto({
    required String conceptId,
    required String conceptName,
    required int affectedStudentCount,
    required int criticalCount,
    required int highCount,
    required int mediumCount,
    required int lowCount,
    required int prerequisiteRelatedCount,
  }) = _TeacherConceptGapStatDtoImpl;

  factory TeacherConceptGapStatDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherConceptGapStatDto(
      conceptId: jsonSerialization['conceptId'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      affectedStudentCount: jsonSerialization['affectedStudentCount'] as int,
      criticalCount: jsonSerialization['criticalCount'] as int,
      highCount: jsonSerialization['highCount'] as int,
      mediumCount: jsonSerialization['mediumCount'] as int,
      lowCount: jsonSerialization['lowCount'] as int,
      prerequisiteRelatedCount:
          jsonSerialization['prerequisiteRelatedCount'] as int,
    );
  }

  String conceptId;

  String conceptName;

  int affectedStudentCount;

  int criticalCount;

  int highCount;

  int mediumCount;

  int lowCount;

  int prerequisiteRelatedCount;

  /// Returns a shallow copy of this [TeacherConceptGapStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherConceptGapStatDto copyWith({
    String? conceptId,
    String? conceptName,
    int? affectedStudentCount,
    int? criticalCount,
    int? highCount,
    int? mediumCount,
    int? lowCount,
    int? prerequisiteRelatedCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherConceptGapStatDto',
      'conceptId': conceptId,
      'conceptName': conceptName,
      'affectedStudentCount': affectedStudentCount,
      'criticalCount': criticalCount,
      'highCount': highCount,
      'mediumCount': mediumCount,
      'lowCount': lowCount,
      'prerequisiteRelatedCount': prerequisiteRelatedCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherConceptGapStatDto',
      'conceptId': conceptId,
      'conceptName': conceptName,
      'affectedStudentCount': affectedStudentCount,
      'criticalCount': criticalCount,
      'highCount': highCount,
      'mediumCount': mediumCount,
      'lowCount': lowCount,
      'prerequisiteRelatedCount': prerequisiteRelatedCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherConceptGapStatDtoImpl extends TeacherConceptGapStatDto {
  _TeacherConceptGapStatDtoImpl({
    required String conceptId,
    required String conceptName,
    required int affectedStudentCount,
    required int criticalCount,
    required int highCount,
    required int mediumCount,
    required int lowCount,
    required int prerequisiteRelatedCount,
  }) : super._(
         conceptId: conceptId,
         conceptName: conceptName,
         affectedStudentCount: affectedStudentCount,
         criticalCount: criticalCount,
         highCount: highCount,
         mediumCount: mediumCount,
         lowCount: lowCount,
         prerequisiteRelatedCount: prerequisiteRelatedCount,
       );

  /// Returns a shallow copy of this [TeacherConceptGapStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherConceptGapStatDto copyWith({
    String? conceptId,
    String? conceptName,
    int? affectedStudentCount,
    int? criticalCount,
    int? highCount,
    int? mediumCount,
    int? lowCount,
    int? prerequisiteRelatedCount,
  }) {
    return TeacherConceptGapStatDto(
      conceptId: conceptId ?? this.conceptId,
      conceptName: conceptName ?? this.conceptName,
      affectedStudentCount: affectedStudentCount ?? this.affectedStudentCount,
      criticalCount: criticalCount ?? this.criticalCount,
      highCount: highCount ?? this.highCount,
      mediumCount: mediumCount ?? this.mediumCount,
      lowCount: lowCount ?? this.lowCount,
      prerequisiteRelatedCount:
          prerequisiteRelatedCount ?? this.prerequisiteRelatedCount,
    );
  }
}
