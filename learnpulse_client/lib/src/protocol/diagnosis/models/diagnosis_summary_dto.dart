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

/// Summary of knowledge gap diagnosis for a student in a single course.
abstract class DiagnosisSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DiagnosisSummaryDto._({
    required this.courseId,
    required this.courseCode,
    required this.algorithmVersion,
    required this.totalApprovedConcepts,
    required this.assessedConceptCount,
    required this.unassessedConceptCount,
    required this.activeGapCount,
    required this.criticalCount,
    required this.highCount,
    required this.mediumCount,
    required this.lowCount,
    required this.prerequisiteRelatedCount,
    required this.resolvedGapCount,
    required this.topPriorityConceptNames,
    this.lastDiagnosedAt,
  });

  factory DiagnosisSummaryDto({
    required String courseId,
    required String courseCode,
    required String algorithmVersion,
    required int totalApprovedConcepts,
    required int assessedConceptCount,
    required int unassessedConceptCount,
    required int activeGapCount,
    required int criticalCount,
    required int highCount,
    required int mediumCount,
    required int lowCount,
    required int prerequisiteRelatedCount,
    required int resolvedGapCount,
    required List<String> topPriorityConceptNames,
    DateTime? lastDiagnosedAt,
  }) = _DiagnosisSummaryDtoImpl;

  factory DiagnosisSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiagnosisSummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      totalApprovedConcepts: jsonSerialization['totalApprovedConcepts'] as int,
      assessedConceptCount: jsonSerialization['assessedConceptCount'] as int,
      unassessedConceptCount:
          jsonSerialization['unassessedConceptCount'] as int,
      activeGapCount: jsonSerialization['activeGapCount'] as int,
      criticalCount: jsonSerialization['criticalCount'] as int,
      highCount: jsonSerialization['highCount'] as int,
      mediumCount: jsonSerialization['mediumCount'] as int,
      lowCount: jsonSerialization['lowCount'] as int,
      prerequisiteRelatedCount:
          jsonSerialization['prerequisiteRelatedCount'] as int,
      resolvedGapCount: jsonSerialization['resolvedGapCount'] as int,
      topPriorityConceptNames: _ii81frjq.Protocol().deserialize<List<String>>(
        jsonSerialization['topPriorityConceptNames'],
      ),
      lastDiagnosedAt: jsonSerialization['lastDiagnosedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastDiagnosedAt'],
            ),
    );
  }

  String courseId;

  String courseCode;

  String algorithmVersion;

  int totalApprovedConcepts;

  int assessedConceptCount;

  int unassessedConceptCount;

  int activeGapCount;

  int criticalCount;

  int highCount;

  int mediumCount;

  int lowCount;

  int prerequisiteRelatedCount;

  int resolvedGapCount;

  List<String> topPriorityConceptNames;

  DateTime? lastDiagnosedAt;

  /// Returns a shallow copy of this [DiagnosisSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DiagnosisSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    String? algorithmVersion,
    int? totalApprovedConcepts,
    int? assessedConceptCount,
    int? unassessedConceptCount,
    int? activeGapCount,
    int? criticalCount,
    int? highCount,
    int? mediumCount,
    int? lowCount,
    int? prerequisiteRelatedCount,
    int? resolvedGapCount,
    List<String>? topPriorityConceptNames,
    DateTime? lastDiagnosedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiagnosisSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'algorithmVersion': algorithmVersion,
      'totalApprovedConcepts': totalApprovedConcepts,
      'assessedConceptCount': assessedConceptCount,
      'unassessedConceptCount': unassessedConceptCount,
      'activeGapCount': activeGapCount,
      'criticalCount': criticalCount,
      'highCount': highCount,
      'mediumCount': mediumCount,
      'lowCount': lowCount,
      'prerequisiteRelatedCount': prerequisiteRelatedCount,
      'resolvedGapCount': resolvedGapCount,
      'topPriorityConceptNames': topPriorityConceptNames.toJson(),
      if (lastDiagnosedAt != null) 'lastDiagnosedAt': lastDiagnosedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiagnosisSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'algorithmVersion': algorithmVersion,
      'totalApprovedConcepts': totalApprovedConcepts,
      'assessedConceptCount': assessedConceptCount,
      'unassessedConceptCount': unassessedConceptCount,
      'activeGapCount': activeGapCount,
      'criticalCount': criticalCount,
      'highCount': highCount,
      'mediumCount': mediumCount,
      'lowCount': lowCount,
      'prerequisiteRelatedCount': prerequisiteRelatedCount,
      'resolvedGapCount': resolvedGapCount,
      'topPriorityConceptNames': topPriorityConceptNames.toJson(),
      if (lastDiagnosedAt != null) 'lastDiagnosedAt': lastDiagnosedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DiagnosisSummaryDtoImpl extends DiagnosisSummaryDto {
  _DiagnosisSummaryDtoImpl({
    required String courseId,
    required String courseCode,
    required String algorithmVersion,
    required int totalApprovedConcepts,
    required int assessedConceptCount,
    required int unassessedConceptCount,
    required int activeGapCount,
    required int criticalCount,
    required int highCount,
    required int mediumCount,
    required int lowCount,
    required int prerequisiteRelatedCount,
    required int resolvedGapCount,
    required List<String> topPriorityConceptNames,
    DateTime? lastDiagnosedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         algorithmVersion: algorithmVersion,
         totalApprovedConcepts: totalApprovedConcepts,
         assessedConceptCount: assessedConceptCount,
         unassessedConceptCount: unassessedConceptCount,
         activeGapCount: activeGapCount,
         criticalCount: criticalCount,
         highCount: highCount,
         mediumCount: mediumCount,
         lowCount: lowCount,
         prerequisiteRelatedCount: prerequisiteRelatedCount,
         resolvedGapCount: resolvedGapCount,
         topPriorityConceptNames: topPriorityConceptNames,
         lastDiagnosedAt: lastDiagnosedAt,
       );

  /// Returns a shallow copy of this [DiagnosisSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DiagnosisSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    String? algorithmVersion,
    int? totalApprovedConcepts,
    int? assessedConceptCount,
    int? unassessedConceptCount,
    int? activeGapCount,
    int? criticalCount,
    int? highCount,
    int? mediumCount,
    int? lowCount,
    int? prerequisiteRelatedCount,
    int? resolvedGapCount,
    List<String>? topPriorityConceptNames,
    DateTime? lastDiagnosedAt = const _isc.$UndefinedDateTime(),
  }) {
    return DiagnosisSummaryDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      totalApprovedConcepts:
          totalApprovedConcepts ?? this.totalApprovedConcepts,
      assessedConceptCount: assessedConceptCount ?? this.assessedConceptCount,
      unassessedConceptCount:
          unassessedConceptCount ?? this.unassessedConceptCount,
      activeGapCount: activeGapCount ?? this.activeGapCount,
      criticalCount: criticalCount ?? this.criticalCount,
      highCount: highCount ?? this.highCount,
      mediumCount: mediumCount ?? this.mediumCount,
      lowCount: lowCount ?? this.lowCount,
      prerequisiteRelatedCount:
          prerequisiteRelatedCount ?? this.prerequisiteRelatedCount,
      resolvedGapCount: resolvedGapCount ?? this.resolvedGapCount,
      topPriorityConceptNames:
          topPriorityConceptNames ??
          this.topPriorityConceptNames.map((e0) => e0).toList(),
      lastDiagnosedAt: lastDiagnosedAt is _isc.UndefinedSentinel
          ? this.lastDiagnosedAt
          : lastDiagnosedAt,
    );
  }
}
