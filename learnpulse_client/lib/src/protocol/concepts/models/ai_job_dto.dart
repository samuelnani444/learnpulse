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
import '../../concepts/models/ai_job_status.dart' as _ir468dvw;

/// Status DTO for an asynchronous AI concept extraction job.
abstract class AiJobDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiJobDto._({
    required this.jobId,
    this.documentId,
    required this.jobType,
    required this.status,
    required this.attemptCount,
    this.errorCode,
    this.errorMessage,
    this.startedAt,
    this.completedAt,
  });

  factory AiJobDto({
    required String jobId,
    String? documentId,
    required String jobType,
    required _ir468dvw.AiJobStatus status,
    required int attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _AiJobDtoImpl;

  factory AiJobDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiJobDto(
      jobId: jsonSerialization['jobId'] as String,
      documentId: jsonSerialization['documentId'] as String?,
      jobType: jsonSerialization['jobType'] as String,
      status: _ir468dvw.AiJobStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      attemptCount: jsonSerialization['attemptCount'] as int,
      errorCode: jsonSerialization['errorCode'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  String jobId;

  String? documentId;

  String jobType;

  _ir468dvw.AiJobStatus status;

  int attemptCount;

  String? errorCode;

  String? errorMessage;

  DateTime? startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [AiJobDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiJobDto copyWith({
    String? jobId,
    String? documentId,
    String? jobType,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiJobDto',
      'jobId': jobId,
      if (documentId != null) 'documentId': documentId,
      'jobType': jobType,
      'status': status.toJson(),
      'attemptCount': attemptCount,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiJobDto',
      'jobId': jobId,
      if (documentId != null) 'documentId': documentId,
      'jobType': jobType,
      'status': status.toJson(),
      'attemptCount': attemptCount,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AiJobDtoImpl extends AiJobDto {
  _AiJobDtoImpl({
    required String jobId,
    String? documentId,
    required String jobType,
    required _ir468dvw.AiJobStatus status,
    required int attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt,
    DateTime? completedAt,
  }) : super._(
         jobId: jobId,
         documentId: documentId,
         jobType: jobType,
         status: status,
         attemptCount: attemptCount,
         errorCode: errorCode,
         errorMessage: errorMessage,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [AiJobDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiJobDto copyWith({
    String? jobId,
    Object? documentId = _Undefined,
    String? jobType,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    Object? errorCode = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return AiJobDto(
      jobId: jobId ?? this.jobId,
      documentId: documentId is String? ? documentId : this.documentId,
      jobType: jobType ?? this.jobType,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
