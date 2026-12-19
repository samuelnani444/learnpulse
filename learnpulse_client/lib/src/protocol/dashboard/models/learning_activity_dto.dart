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
import '../../dashboard/models/learning_activity_type.dart' as _i4pmxyvv;

/// Single student learning activity event for the dashboard timeline.
abstract class LearningActivityDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningActivityDto._({
    required this.id,
    required this.type,
    required this.title,
    required this.courseCode,
    required this.occurredAt,
    required this.outcomeSummary,
  });

  factory LearningActivityDto({
    required String id,
    required _i4pmxyvv.LearningActivityType type,
    required String title,
    required String courseCode,
    required DateTime occurredAt,
    required String outcomeSummary,
  }) = _LearningActivityDtoImpl;

  factory LearningActivityDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningActivityDto(
      id: jsonSerialization['id'] as String,
      type: _i4pmxyvv.LearningActivityType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      occurredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
      outcomeSummary: jsonSerialization['outcomeSummary'] as String,
    );
  }

  String id;

  _i4pmxyvv.LearningActivityType type;

  String title;

  String courseCode;

  DateTime occurredAt;

  String outcomeSummary;

  /// Returns a shallow copy of this [LearningActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningActivityDto copyWith({
    String? id,
    _i4pmxyvv.LearningActivityType? type,
    String? title,
    String? courseCode,
    DateTime? occurredAt,
    String? outcomeSummary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningActivityDto',
      'id': id,
      'type': type.toJson(),
      'title': title,
      'courseCode': courseCode,
      'occurredAt': occurredAt.toJson(),
      'outcomeSummary': outcomeSummary,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningActivityDto',
      'id': id,
      'type': type.toJson(),
      'title': title,
      'courseCode': courseCode,
      'occurredAt': occurredAt.toJson(),
      'outcomeSummary': outcomeSummary,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LearningActivityDtoImpl extends LearningActivityDto {
  _LearningActivityDtoImpl({
    required String id,
    required _i4pmxyvv.LearningActivityType type,
    required String title,
    required String courseCode,
    required DateTime occurredAt,
    required String outcomeSummary,
  }) : super._(
         id: id,
         type: type,
         title: title,
         courseCode: courseCode,
         occurredAt: occurredAt,
         outcomeSummary: outcomeSummary,
       );

  /// Returns a shallow copy of this [LearningActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningActivityDto copyWith({
    String? id,
    _i4pmxyvv.LearningActivityType? type,
    String? title,
    String? courseCode,
    DateTime? occurredAt,
    String? outcomeSummary,
  }) {
    return LearningActivityDto(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      courseCode: courseCode ?? this.courseCode,
      occurredAt: occurredAt ?? this.occurredAt,
      outcomeSummary: outcomeSummary ?? this.outcomeSummary,
    );
  }
}
