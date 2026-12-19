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
import '../../dashboard/models/recommendation_priority.dart' as _ihapmond;

/// Request for an owning teacher to override priority, pinning, or guidance
/// note on a student's recovery activity. Never modifies status or mastery.
abstract class TeacherActivityOverrideRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherActivityOverrideRequest._({
    this.priority,
    this.isPinned,
    this.teacherNote,
    bool? clearTeacherNote,
  }) : clearTeacherNote = clearTeacherNote ?? false;

  factory TeacherActivityOverrideRequest({
    _ihapmond.RecommendationPriority? priority,
    bool? isPinned,
    String? teacherNote,
    bool? clearTeacherNote,
  }) = _TeacherActivityOverrideRequestImpl;

  factory TeacherActivityOverrideRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherActivityOverrideRequest(
      priority: jsonSerialization['priority'] == null
          ? null
          : _ihapmond.RecommendationPriority.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      isPinned: jsonSerialization['isPinned'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPinned']),
      teacherNote: jsonSerialization['teacherNote'] as String?,
      clearTeacherNote: jsonSerialization['clearTeacherNote'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['clearTeacherNote'],
            ),
    );
  }

  _ihapmond.RecommendationPriority? priority;

  bool? isPinned;

  String? teacherNote;

  bool clearTeacherNote;

  /// Returns a shallow copy of this [TeacherActivityOverrideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherActivityOverrideRequest copyWith({
    _ihapmond.RecommendationPriority? priority,
    bool? isPinned,
    String? teacherNote,
    bool? clearTeacherNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherActivityOverrideRequest',
      if (priority != null) 'priority': priority?.toJson(),
      if (isPinned != null) 'isPinned': isPinned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      'clearTeacherNote': clearTeacherNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherActivityOverrideRequest',
      if (priority != null) 'priority': priority?.toJson(),
      if (isPinned != null) 'isPinned': isPinned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      'clearTeacherNote': clearTeacherNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherActivityOverrideRequestImpl
    extends TeacherActivityOverrideRequest {
  _TeacherActivityOverrideRequestImpl({
    _ihapmond.RecommendationPriority? priority,
    bool? isPinned,
    String? teacherNote,
    bool? clearTeacherNote,
  }) : super._(
         priority: priority,
         isPinned: isPinned,
         teacherNote: teacherNote,
         clearTeacherNote: clearTeacherNote,
       );

  /// Returns a shallow copy of this [TeacherActivityOverrideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherActivityOverrideRequest copyWith({
    Object? priority = _Undefined,
    Object? isPinned = _Undefined,
    Object? teacherNote = _Undefined,
    bool? clearTeacherNote,
  }) {
    return TeacherActivityOverrideRequest(
      priority: priority is _ihapmond.RecommendationPriority?
          ? priority
          : this.priority,
      isPinned: isPinned is bool? ? isPinned : this.isPinned,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      clearTeacherNote: clearTeacherNote ?? this.clearTeacherNote,
    );
  }
}
