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
import '../../documents/models/document_status.dart' as _iwoge0r8;

/// Client-safe document metadata omitting internal storage paths and user IDs.
abstract class CourseDocumentDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseDocumentDto._({
    required this.documentId,
    required this.courseId,
    this.subjectId,
    required this.fileName,
    required this.fileSizeBytes,
    this.pageCount,
    required this.status,
    this.errorCode,
    this.errorMessage,
    required this.chunkCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CourseDocumentDto({
    required String documentId,
    required String courseId,
    String? subjectId,
    required String fileName,
    required int fileSizeBytes,
    int? pageCount,
    required _iwoge0r8.DocumentStatus status,
    String? errorCode,
    String? errorMessage,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CourseDocumentDtoImpl;

  factory CourseDocumentDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseDocumentDto(
      documentId: jsonSerialization['documentId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      subjectId: jsonSerialization['subjectId'] as String?,
      fileName: jsonSerialization['fileName'] as String,
      fileSizeBytes: jsonSerialization['fileSizeBytes'] as int,
      pageCount: jsonSerialization['pageCount'] as int?,
      status: _iwoge0r8.DocumentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      errorCode: jsonSerialization['errorCode'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      chunkCount: jsonSerialization['chunkCount'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String documentId;

  String courseId;

  String? subjectId;

  String fileName;

  int fileSizeBytes;

  int? pageCount;

  _iwoge0r8.DocumentStatus status;

  String? errorCode;

  String? errorMessage;

  int chunkCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CourseDocumentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseDocumentDto copyWith({
    String? documentId,
    String? courseId,
    String? subjectId,
    String? fileName,
    int? fileSizeBytes,
    int? pageCount,
    _iwoge0r8.DocumentStatus? status,
    String? errorCode,
    String? errorMessage,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseDocumentDto',
      'documentId': documentId,
      'courseId': courseId,
      if (subjectId != null) 'subjectId': subjectId,
      'fileName': fileName,
      'fileSizeBytes': fileSizeBytes,
      if (pageCount != null) 'pageCount': pageCount,
      'status': status.toJson(),
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseDocumentDto',
      'documentId': documentId,
      'courseId': courseId,
      if (subjectId != null) 'subjectId': subjectId,
      'fileName': fileName,
      'fileSizeBytes': fileSizeBytes,
      if (pageCount != null) 'pageCount': pageCount,
      'status': status.toJson(),
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseDocumentDtoImpl extends CourseDocumentDto {
  _CourseDocumentDtoImpl({
    required String documentId,
    required String courseId,
    String? subjectId,
    required String fileName,
    required int fileSizeBytes,
    int? pageCount,
    required _iwoge0r8.DocumentStatus status,
    String? errorCode,
    String? errorMessage,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         documentId: documentId,
         courseId: courseId,
         subjectId: subjectId,
         fileName: fileName,
         fileSizeBytes: fileSizeBytes,
         pageCount: pageCount,
         status: status,
         errorCode: errorCode,
         errorMessage: errorMessage,
         chunkCount: chunkCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CourseDocumentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseDocumentDto copyWith({
    String? documentId,
    String? courseId,
    Object? subjectId = _Undefined,
    String? fileName,
    int? fileSizeBytes,
    Object? pageCount = _Undefined,
    _iwoge0r8.DocumentStatus? status,
    Object? errorCode = _Undefined,
    Object? errorMessage = _Undefined,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CourseDocumentDto(
      documentId: documentId ?? this.documentId,
      courseId: courseId ?? this.courseId,
      subjectId: subjectId is String? ? subjectId : this.subjectId,
      fileName: fileName ?? this.fileName,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      pageCount: pageCount is int? ? pageCount : this.pageCount,
      status: status ?? this.status,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      chunkCount: chunkCount ?? this.chunkCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
