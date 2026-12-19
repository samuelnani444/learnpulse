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

/// Request for an owning teacher to set or clear a guidance note on a
/// student's recovery plan.
abstract class TeacherPlanNoteRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherPlanNoteRequest._({this.teacherNote});

  factory TeacherPlanNoteRequest({String? teacherNote}) =
      _TeacherPlanNoteRequestImpl;

  factory TeacherPlanNoteRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherPlanNoteRequest(
      teacherNote: jsonSerialization['teacherNote'] as String?,
    );
  }

  String? teacherNote;

  /// Returns a shallow copy of this [TeacherPlanNoteRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherPlanNoteRequest copyWith({String? teacherNote});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherPlanNoteRequest',
      if (teacherNote != null) 'teacherNote': teacherNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherPlanNoteRequest',
      if (teacherNote != null) 'teacherNote': teacherNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherPlanNoteRequestImpl extends TeacherPlanNoteRequest {
  _TeacherPlanNoteRequestImpl({String? teacherNote})
    : super._(teacherNote: teacherNote);

  /// Returns a shallow copy of this [TeacherPlanNoteRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherPlanNoteRequest copyWith({Object? teacherNote = _Undefined}) {
    return TeacherPlanNoteRequest(
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
    );
  }
}
