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

/// Input payload for creating or updating a subject within a course.
abstract class SubjectRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubjectRequest._({
    required this.code,
    required this.title,
    this.description,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory SubjectRequest({
    required String code,
    required String title,
    String? description,
    int? sortOrder,
  }) = _SubjectRequestImpl;

  factory SubjectRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubjectRequest(
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int?,
    );
  }

  String code;

  String title;

  String? description;

  int sortOrder;

  /// Returns a shallow copy of this [SubjectRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubjectRequest copyWith({
    String? code,
    String? title,
    String? description,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubjectRequest',
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubjectRequest',
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubjectRequestImpl extends SubjectRequest {
  _SubjectRequestImpl({
    required String code,
    required String title,
    String? description,
    int? sortOrder,
  }) : super._(
         code: code,
         title: title,
         description: description,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [SubjectRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubjectRequest copyWith({
    String? code,
    String? title,
    Object? description = _Undefined,
    int? sortOrder,
  }) {
    return SubjectRequest(
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
