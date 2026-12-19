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
import 'package:learnpulse_client/src/protocol/protocol.dart' as _ii81frjq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../diagnosis/models/gap_severity.dart' as _ii5jzluq;
import '../../diagnosis/models/gap_status.dart' as _ij4xr9gk;
import '../../diagnosis/models/knowledge_gap_evidence_dto.dart' as _iwfs1dg3;
import '../../diagnosis/models/prerequisite_gap_link_dto.dart' as _il22jyya;
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Client-safe representation of a diagnosed concept knowledge gap.
///
/// Intentionally omits `studentAuthUserId`.
abstract class KnowledgeGapDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  KnowledgeGapDto._({
    this.gapId,
    required this.courseId,
    required this.courseCode,
    required this.conceptId,
    required this.conceptName,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
    required this.severity,
    required this.diagnosisReason,
    required this.isPrerequisiteRelated,
    required this.isUnassessed,
    required this.status,
    required this.evidenceCount,
    required this.algorithmVersion,
    required this.prerequisiteLinks,
    required this.evidences,
    required this.updatedAt,
    this.resolvedAt,
  });

  factory KnowledgeGapDto({
    String? gapId,
    required String courseId,
    required String courseCode,
    required String conceptId,
    required String conceptName,
    required double masteryPercent,
    required double confidencePercent,
    required _idnk340j.MasteryBand band,
    required _ii5jzluq.GapSeverity severity,
    required String diagnosisReason,
    required bool isPrerequisiteRelated,
    required bool isUnassessed,
    required _ij4xr9gk.GapStatus status,
    required int evidenceCount,
    required String algorithmVersion,
    required List<_il22jyya.PrerequisiteGapLinkDto> prerequisiteLinks,
    required List<_iwfs1dg3.KnowledgeGapEvidenceDto> evidences,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) = _KnowledgeGapDtoImpl;

  factory KnowledgeGapDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return KnowledgeGapDto(
      gapId: jsonSerialization['gapId'] as String?,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      conceptId: jsonSerialization['conceptId'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      masteryPercent: (jsonSerialization['masteryPercent'] as num).toDouble(),
      confidencePercent: (jsonSerialization['confidencePercent'] as num)
          .toDouble(),
      band: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['band'] as String),
      ),
      severity: _ii5jzluq.GapSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      diagnosisReason: jsonSerialization['diagnosisReason'] as String,
      isPrerequisiteRelated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isPrerequisiteRelated'],
      ),
      isUnassessed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isUnassessed'],
      ),
      status: _ij4xr9gk.GapStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      evidenceCount: jsonSerialization['evidenceCount'] as int,
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      prerequisiteLinks: _ii81frjq.Protocol()
          .deserialize<List<_il22jyya.PrerequisiteGapLinkDto>>(
            jsonSerialization['prerequisiteLinks'],
          ),
      evidences: _ii81frjq.Protocol()
          .deserialize<List<_iwfs1dg3.KnowledgeGapEvidenceDto>>(
            jsonSerialization['evidences'],
          ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  String? gapId;

  String courseId;

  String courseCode;

  String conceptId;

  String conceptName;

  double masteryPercent;

  double confidencePercent;

  _idnk340j.MasteryBand band;

  _ii5jzluq.GapSeverity severity;

  String diagnosisReason;

  bool isPrerequisiteRelated;

  bool isUnassessed;

  _ij4xr9gk.GapStatus status;

  int evidenceCount;

  String algorithmVersion;

  List<_il22jyya.PrerequisiteGapLinkDto> prerequisiteLinks;

  List<_iwfs1dg3.KnowledgeGapEvidenceDto> evidences;

  DateTime updatedAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [KnowledgeGapDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  KnowledgeGapDto copyWith({
    String? gapId,
    String? courseId,
    String? courseCode,
    String? conceptId,
    String? conceptName,
    double? masteryPercent,
    double? confidencePercent,
    _idnk340j.MasteryBand? band,
    _ii5jzluq.GapSeverity? severity,
    String? diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    String? algorithmVersion,
    List<_il22jyya.PrerequisiteGapLinkDto>? prerequisiteLinks,
    List<_iwfs1dg3.KnowledgeGapEvidenceDto>? evidences,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KnowledgeGapDto',
      if (gapId != null) 'gapId': gapId,
      'courseId': courseId,
      'courseCode': courseCode,
      'conceptId': conceptId,
      'conceptName': conceptName,
      'masteryPercent': masteryPercent,
      'confidencePercent': confidencePercent,
      'band': band.toJson(),
      'severity': severity.toJson(),
      'diagnosisReason': diagnosisReason,
      'isPrerequisiteRelated': isPrerequisiteRelated,
      'isUnassessed': isUnassessed,
      'status': status.toJson(),
      'evidenceCount': evidenceCount,
      'algorithmVersion': algorithmVersion,
      'prerequisiteLinks': prerequisiteLinks.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'evidences': evidences.toJson(valueToJson: (v) => v.toJson()),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'KnowledgeGapDto',
      if (gapId != null) 'gapId': gapId,
      'courseId': courseId,
      'courseCode': courseCode,
      'conceptId': conceptId,
      'conceptName': conceptName,
      'masteryPercent': masteryPercent,
      'confidencePercent': confidencePercent,
      'band': band.toJson(),
      'severity': severity.toJson(),
      'diagnosisReason': diagnosisReason,
      'isPrerequisiteRelated': isPrerequisiteRelated,
      'isUnassessed': isUnassessed,
      'status': status.toJson(),
      'evidenceCount': evidenceCount,
      'algorithmVersion': algorithmVersion,
      'prerequisiteLinks': prerequisiteLinks.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'evidences': evidences.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KnowledgeGapDtoImpl extends KnowledgeGapDto {
  _KnowledgeGapDtoImpl({
    String? gapId,
    required String courseId,
    required String courseCode,
    required String conceptId,
    required String conceptName,
    required double masteryPercent,
    required double confidencePercent,
    required _idnk340j.MasteryBand band,
    required _ii5jzluq.GapSeverity severity,
    required String diagnosisReason,
    required bool isPrerequisiteRelated,
    required bool isUnassessed,
    required _ij4xr9gk.GapStatus status,
    required int evidenceCount,
    required String algorithmVersion,
    required List<_il22jyya.PrerequisiteGapLinkDto> prerequisiteLinks,
    required List<_iwfs1dg3.KnowledgeGapEvidenceDto> evidences,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) : super._(
         gapId: gapId,
         courseId: courseId,
         courseCode: courseCode,
         conceptId: conceptId,
         conceptName: conceptName,
         masteryPercent: masteryPercent,
         confidencePercent: confidencePercent,
         band: band,
         severity: severity,
         diagnosisReason: diagnosisReason,
         isPrerequisiteRelated: isPrerequisiteRelated,
         isUnassessed: isUnassessed,
         status: status,
         evidenceCount: evidenceCount,
         algorithmVersion: algorithmVersion,
         prerequisiteLinks: prerequisiteLinks,
         evidences: evidences,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [KnowledgeGapDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  KnowledgeGapDto copyWith({
    Object? gapId = _Undefined,
    String? courseId,
    String? courseCode,
    String? conceptId,
    String? conceptName,
    double? masteryPercent,
    double? confidencePercent,
    _idnk340j.MasteryBand? band,
    _ii5jzluq.GapSeverity? severity,
    String? diagnosisReason,
    bool? isPrerequisiteRelated,
    bool? isUnassessed,
    _ij4xr9gk.GapStatus? status,
    int? evidenceCount,
    String? algorithmVersion,
    List<_il22jyya.PrerequisiteGapLinkDto>? prerequisiteLinks,
    List<_iwfs1dg3.KnowledgeGapEvidenceDto>? evidences,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return KnowledgeGapDto(
      gapId: gapId is String? ? gapId : this.gapId,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      conceptId: conceptId ?? this.conceptId,
      conceptName: conceptName ?? this.conceptName,
      masteryPercent: masteryPercent ?? this.masteryPercent,
      confidencePercent: confidencePercent ?? this.confidencePercent,
      band: band ?? this.band,
      severity: severity ?? this.severity,
      diagnosisReason: diagnosisReason ?? this.diagnosisReason,
      isPrerequisiteRelated:
          isPrerequisiteRelated ?? this.isPrerequisiteRelated,
      isUnassessed: isUnassessed ?? this.isUnassessed,
      status: status ?? this.status,
      evidenceCount: evidenceCount ?? this.evidenceCount,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      prerequisiteLinks:
          prerequisiteLinks ??
          this.prerequisiteLinks.map((e0) => e0.copyWith()).toList(),
      evidences:
          evidences ?? this.evidences.map((e0) => e0.copyWith()).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
