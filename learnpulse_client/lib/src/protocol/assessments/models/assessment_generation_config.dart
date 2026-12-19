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

/// Input configuration for generating a draft diagnostic or practice assessment.
abstract class AssessmentGenerationConfig
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssessmentGenerationConfig._({
    required this.title,
    this.description,
    this.subjectId,
    this.conceptIds,
    required this.questionCount,
    this.timeLimitMinutes,
    this.dueAt,
  });

  factory AssessmentGenerationConfig({
    required String title,
    String? description,
    String? subjectId,
    List<String>? conceptIds,
    required int questionCount,
    int? timeLimitMinutes,
    DateTime? dueAt,
  }) = _AssessmentGenerationConfigImpl;

  factory AssessmentGenerationConfig.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssessmentGenerationConfig(
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      subjectId: jsonSerialization['subjectId'] as String?,
      conceptIds: jsonSerialization['conceptIds'] == null
          ? null
          : _ii81frjq.Protocol().deserialize<List<String>>(
              jsonSerialization['conceptIds'],
            ),
      questionCount: jsonSerialization['questionCount'] as int,
      timeLimitMinutes: jsonSerialization['timeLimitMinutes'] as int?,
      dueAt: jsonSerialization['dueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
    );
  }

  String title;

  String? description;

  String? subjectId;

  List<String>? conceptIds;

  int questionCount;

  int? timeLimitMinutes;

  DateTime? dueAt;

  /// Returns a shallow copy of this [AssessmentGenerationConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssessmentGenerationConfig copyWith({
    String? title,
    String? description,
    String? subjectId,
    List<String>? conceptIds = const _isc.$UndefinedList<String>(),
    int? questionCount,
    int? timeLimitMinutes,
    DateTime? dueAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssessmentGenerationConfig',
      'title': title,
      if (description != null) 'description': description,
      if (subjectId != null) 'subjectId': subjectId,
      if (conceptIds != null) 'conceptIds': conceptIds?.toJson(),
      'questionCount': questionCount,
      if (timeLimitMinutes != null) 'timeLimitMinutes': timeLimitMinutes,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssessmentGenerationConfig',
      'title': title,
      if (description != null) 'description': description,
      if (subjectId != null) 'subjectId': subjectId,
      if (conceptIds != null) 'conceptIds': conceptIds?.toJson(),
      'questionCount': questionCount,
      if (timeLimitMinutes != null) 'timeLimitMinutes': timeLimitMinutes,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssessmentGenerationConfigImpl extends AssessmentGenerationConfig {
  _AssessmentGenerationConfigImpl({
    required String title,
    String? description,
    String? subjectId,
    List<String>? conceptIds,
    required int questionCount,
    int? timeLimitMinutes,
    DateTime? dueAt,
  }) : super._(
         title: title,
         description: description,
         subjectId: subjectId,
         conceptIds: conceptIds,
         questionCount: questionCount,
         timeLimitMinutes: timeLimitMinutes,
         dueAt: dueAt,
       );

  /// Returns a shallow copy of this [AssessmentGenerationConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssessmentGenerationConfig copyWith({
    String? title,
    Object? description = _Undefined,
    Object? subjectId = _Undefined,
    List<String>? conceptIds = const _isc.$UndefinedList<String>(),
    int? questionCount,
    Object? timeLimitMinutes = _Undefined,
    DateTime? dueAt = const _isc.$UndefinedDateTime(),
  }) {
    return AssessmentGenerationConfig(
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      subjectId: subjectId is String? ? subjectId : this.subjectId,
      conceptIds: conceptIds is _isc.UndefinedSentinel
          ? this.conceptIds?.map((e0) => e0).toList()
          : conceptIds,
      questionCount: questionCount ?? this.questionCount,
      timeLimitMinutes: timeLimitMinutes is int?
          ? timeLimitMinutes
          : this.timeLimitMinutes,
      dueAt: dueAt is _isc.UndefinedSentinel ? this.dueAt : dueAt,
    );
  }
}
