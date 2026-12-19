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

/// Chronological data point showing average improvement delta over time.
abstract class ImprovementTrendDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ImprovementTrendDto._({
    required this.label,
    required this.recordedAt,
    required this.averageBaselineMastery,
    required this.averageReassessmentMastery,
    required this.averageDelta,
    required this.measuredConceptCount,
  });

  factory ImprovementTrendDto({
    required String label,
    required DateTime recordedAt,
    required double averageBaselineMastery,
    required double averageReassessmentMastery,
    required double averageDelta,
    required int measuredConceptCount,
  }) = _ImprovementTrendDtoImpl;

  factory ImprovementTrendDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImprovementTrendDto(
      label: jsonSerialization['label'] as String,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      averageBaselineMastery:
          (jsonSerialization['averageBaselineMastery'] as num).toDouble(),
      averageReassessmentMastery:
          (jsonSerialization['averageReassessmentMastery'] as num).toDouble(),
      averageDelta: (jsonSerialization['averageDelta'] as num).toDouble(),
      measuredConceptCount: jsonSerialization['measuredConceptCount'] as int,
    );
  }

  String label;

  DateTime recordedAt;

  double averageBaselineMastery;

  double averageReassessmentMastery;

  double averageDelta;

  int measuredConceptCount;

  /// Returns a shallow copy of this [ImprovementTrendDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ImprovementTrendDto copyWith({
    String? label,
    DateTime? recordedAt,
    double? averageBaselineMastery,
    double? averageReassessmentMastery,
    double? averageDelta,
    int? measuredConceptCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImprovementTrendDto',
      'label': label,
      'recordedAt': recordedAt.toJson(),
      'averageBaselineMastery': averageBaselineMastery,
      'averageReassessmentMastery': averageReassessmentMastery,
      'averageDelta': averageDelta,
      'measuredConceptCount': measuredConceptCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImprovementTrendDto',
      'label': label,
      'recordedAt': recordedAt.toJson(),
      'averageBaselineMastery': averageBaselineMastery,
      'averageReassessmentMastery': averageReassessmentMastery,
      'averageDelta': averageDelta,
      'measuredConceptCount': measuredConceptCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ImprovementTrendDtoImpl extends ImprovementTrendDto {
  _ImprovementTrendDtoImpl({
    required String label,
    required DateTime recordedAt,
    required double averageBaselineMastery,
    required double averageReassessmentMastery,
    required double averageDelta,
    required int measuredConceptCount,
  }) : super._(
         label: label,
         recordedAt: recordedAt,
         averageBaselineMastery: averageBaselineMastery,
         averageReassessmentMastery: averageReassessmentMastery,
         averageDelta: averageDelta,
         measuredConceptCount: measuredConceptCount,
       );

  /// Returns a shallow copy of this [ImprovementTrendDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ImprovementTrendDto copyWith({
    String? label,
    DateTime? recordedAt,
    double? averageBaselineMastery,
    double? averageReassessmentMastery,
    double? averageDelta,
    int? measuredConceptCount,
  }) {
    return ImprovementTrendDto(
      label: label ?? this.label,
      recordedAt: recordedAt ?? this.recordedAt,
      averageBaselineMastery:
          averageBaselineMastery ?? this.averageBaselineMastery,
      averageReassessmentMastery:
          averageReassessmentMastery ?? this.averageReassessmentMastery,
      averageDelta: averageDelta ?? this.averageDelta,
      measuredConceptCount: measuredConceptCount ?? this.measuredConceptCount,
    );
  }
}
