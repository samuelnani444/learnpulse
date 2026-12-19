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
import '../../mastery/models/mastery_band.dart' as _idnk340j;
import '../../reassessment/models/improvement_category.dart' as _inatm9at;

/// Client-safe concept-level mastery improvement measurement.
///
/// Intentionally omits `studentAuthUserId` and internal snapshot IDs.
abstract class ConceptImprovementDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptImprovementDto._({
    required this.courseId,
    required this.courseCode,
    required this.conceptId,
    required this.conceptName,
    this.baselineMasteryPercent,
    this.reassessmentMasteryPercent,
    this.improvementDelta,
    required this.baselineBand,
    required this.reassessmentBand,
    required this.category,
    required this.algorithmVersion,
    required this.recordedAt,
  });

  factory ConceptImprovementDto({
    required String courseId,
    required String courseCode,
    required String conceptId,
    required String conceptName,
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    required _idnk340j.MasteryBand baselineBand,
    required _idnk340j.MasteryBand reassessmentBand,
    required _inatm9at.ImprovementCategory category,
    required String algorithmVersion,
    required DateTime recordedAt,
  }) = _ConceptImprovementDtoImpl;

  factory ConceptImprovementDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConceptImprovementDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      conceptId: jsonSerialization['conceptId'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      baselineMasteryPercent:
          (jsonSerialization['baselineMasteryPercent'] as num?)?.toDouble(),
      reassessmentMasteryPercent:
          (jsonSerialization['reassessmentMasteryPercent'] as num?)?.toDouble(),
      improvementDelta: (jsonSerialization['improvementDelta'] as num?)
          ?.toDouble(),
      baselineBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['baselineBand'] as String),
      ),
      reassessmentBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['reassessmentBand'] as String),
      ),
      category: _inatm9at.ImprovementCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  String courseId;

  String courseCode;

  String conceptId;

  String conceptName;

  double? baselineMasteryPercent;

  double? reassessmentMasteryPercent;

  double? improvementDelta;

  _idnk340j.MasteryBand baselineBand;

  _idnk340j.MasteryBand reassessmentBand;

  _inatm9at.ImprovementCategory category;

  String algorithmVersion;

  DateTime recordedAt;

  /// Returns a shallow copy of this [ConceptImprovementDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptImprovementDto copyWith({
    String? courseId,
    String? courseCode,
    String? conceptId,
    String? conceptName,
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    _idnk340j.MasteryBand? baselineBand,
    _idnk340j.MasteryBand? reassessmentBand,
    _inatm9at.ImprovementCategory? category,
    String? algorithmVersion,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptImprovementDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'conceptId': conceptId,
      'conceptName': conceptName,
      if (baselineMasteryPercent != null)
        'baselineMasteryPercent': baselineMasteryPercent,
      if (reassessmentMasteryPercent != null)
        'reassessmentMasteryPercent': reassessmentMasteryPercent,
      if (improvementDelta != null) 'improvementDelta': improvementDelta,
      'baselineBand': baselineBand.toJson(),
      'reassessmentBand': reassessmentBand.toJson(),
      'category': category.toJson(),
      'algorithmVersion': algorithmVersion,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptImprovementDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'conceptId': conceptId,
      'conceptName': conceptName,
      if (baselineMasteryPercent != null)
        'baselineMasteryPercent': baselineMasteryPercent,
      if (reassessmentMasteryPercent != null)
        'reassessmentMasteryPercent': reassessmentMasteryPercent,
      if (improvementDelta != null) 'improvementDelta': improvementDelta,
      'baselineBand': baselineBand.toJson(),
      'reassessmentBand': reassessmentBand.toJson(),
      'category': category.toJson(),
      'algorithmVersion': algorithmVersion,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConceptImprovementDtoImpl extends ConceptImprovementDto {
  _ConceptImprovementDtoImpl({
    required String courseId,
    required String courseCode,
    required String conceptId,
    required String conceptName,
    double? baselineMasteryPercent,
    double? reassessmentMasteryPercent,
    double? improvementDelta,
    required _idnk340j.MasteryBand baselineBand,
    required _idnk340j.MasteryBand reassessmentBand,
    required _inatm9at.ImprovementCategory category,
    required String algorithmVersion,
    required DateTime recordedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         conceptId: conceptId,
         conceptName: conceptName,
         baselineMasteryPercent: baselineMasteryPercent,
         reassessmentMasteryPercent: reassessmentMasteryPercent,
         improvementDelta: improvementDelta,
         baselineBand: baselineBand,
         reassessmentBand: reassessmentBand,
         category: category,
         algorithmVersion: algorithmVersion,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [ConceptImprovementDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptImprovementDto copyWith({
    String? courseId,
    String? courseCode,
    String? conceptId,
    String? conceptName,
    Object? baselineMasteryPercent = _Undefined,
    Object? reassessmentMasteryPercent = _Undefined,
    Object? improvementDelta = _Undefined,
    _idnk340j.MasteryBand? baselineBand,
    _idnk340j.MasteryBand? reassessmentBand,
    _inatm9at.ImprovementCategory? category,
    String? algorithmVersion,
    DateTime? recordedAt,
  }) {
    return ConceptImprovementDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      conceptId: conceptId ?? this.conceptId,
      conceptName: conceptName ?? this.conceptName,
      baselineMasteryPercent: baselineMasteryPercent is double?
          ? baselineMasteryPercent
          : this.baselineMasteryPercent,
      reassessmentMasteryPercent: reassessmentMasteryPercent is double?
          ? reassessmentMasteryPercent
          : this.reassessmentMasteryPercent,
      improvementDelta: improvementDelta is double?
          ? improvementDelta
          : this.improvementDelta,
      baselineBand: baselineBand ?? this.baselineBand,
      reassessmentBand: reassessmentBand ?? this.reassessmentBand,
      category: category ?? this.category,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
