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
import '../../diagnosis/models/gap_evidence_type.dart' as _i88ujp7x;

/// Client-safe evidence summary supporting a knowledge gap diagnosis.
abstract class KnowledgeGapEvidenceDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  KnowledgeGapEvidenceDto._({
    required this.evidenceType,
    required this.description,
    required this.evidenceTimestamp,
    required this.hasMasterySnapshot,
    required this.hasAttemptEvidence,
  });

  factory KnowledgeGapEvidenceDto({
    required _i88ujp7x.GapEvidenceType evidenceType,
    required String description,
    required DateTime evidenceTimestamp,
    required bool hasMasterySnapshot,
    required bool hasAttemptEvidence,
  }) = _KnowledgeGapEvidenceDtoImpl;

  factory KnowledgeGapEvidenceDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return KnowledgeGapEvidenceDto(
      evidenceType: _i88ujp7x.GapEvidenceType.fromJson(
        (jsonSerialization['evidenceType'] as String),
      ),
      description: jsonSerialization['description'] as String,
      evidenceTimestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['evidenceTimestamp'],
      ),
      hasMasterySnapshot: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasMasterySnapshot'],
      ),
      hasAttemptEvidence: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasAttemptEvidence'],
      ),
    );
  }

  _i88ujp7x.GapEvidenceType evidenceType;

  String description;

  DateTime evidenceTimestamp;

  bool hasMasterySnapshot;

  bool hasAttemptEvidence;

  /// Returns a shallow copy of this [KnowledgeGapEvidenceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  KnowledgeGapEvidenceDto copyWith({
    _i88ujp7x.GapEvidenceType? evidenceType,
    String? description,
    DateTime? evidenceTimestamp,
    bool? hasMasterySnapshot,
    bool? hasAttemptEvidence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KnowledgeGapEvidenceDto',
      'evidenceType': evidenceType.toJson(),
      'description': description,
      'evidenceTimestamp': evidenceTimestamp.toJson(),
      'hasMasterySnapshot': hasMasterySnapshot,
      'hasAttemptEvidence': hasAttemptEvidence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'KnowledgeGapEvidenceDto',
      'evidenceType': evidenceType.toJson(),
      'description': description,
      'evidenceTimestamp': evidenceTimestamp.toJson(),
      'hasMasterySnapshot': hasMasterySnapshot,
      'hasAttemptEvidence': hasAttemptEvidence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _KnowledgeGapEvidenceDtoImpl extends KnowledgeGapEvidenceDto {
  _KnowledgeGapEvidenceDtoImpl({
    required _i88ujp7x.GapEvidenceType evidenceType,
    required String description,
    required DateTime evidenceTimestamp,
    required bool hasMasterySnapshot,
    required bool hasAttemptEvidence,
  }) : super._(
         evidenceType: evidenceType,
         description: description,
         evidenceTimestamp: evidenceTimestamp,
         hasMasterySnapshot: hasMasterySnapshot,
         hasAttemptEvidence: hasAttemptEvidence,
       );

  /// Returns a shallow copy of this [KnowledgeGapEvidenceDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  KnowledgeGapEvidenceDto copyWith({
    _i88ujp7x.GapEvidenceType? evidenceType,
    String? description,
    DateTime? evidenceTimestamp,
    bool? hasMasterySnapshot,
    bool? hasAttemptEvidence,
  }) {
    return KnowledgeGapEvidenceDto(
      evidenceType: evidenceType ?? this.evidenceType,
      description: description ?? this.description,
      evidenceTimestamp: evidenceTimestamp ?? this.evidenceTimestamp,
      hasMasterySnapshot: hasMasterySnapshot ?? this.hasMasterySnapshot,
      hasAttemptEvidence: hasAttemptEvidence ?? this.hasAttemptEvidence,
    );
  }
}
