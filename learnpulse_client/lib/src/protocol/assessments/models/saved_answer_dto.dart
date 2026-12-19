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

/// Previously saved answer returned when resuming an in-progress attempt.
abstract class SavedAnswerDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedAnswerDto._({
    required this.questionId,
    this.selectedOptionId,
    this.selectedBoolean,
    this.answeredAt,
  });

  factory SavedAnswerDto({
    required String questionId,
    String? selectedOptionId,
    bool? selectedBoolean,
    DateTime? answeredAt,
  }) = _SavedAnswerDtoImpl;

  factory SavedAnswerDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedAnswerDto(
      questionId: jsonSerialization['questionId'] as String,
      selectedOptionId: jsonSerialization['selectedOptionId'] as String?,
      selectedBoolean: jsonSerialization['selectedBoolean'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['selectedBoolean'],
            ),
      answeredAt: jsonSerialization['answeredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['answeredAt'],
            ),
    );
  }

  String questionId;

  String? selectedOptionId;

  bool? selectedBoolean;

  DateTime? answeredAt;

  /// Returns a shallow copy of this [SavedAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedAnswerDto copyWith({
    String? questionId,
    String? selectedOptionId,
    bool? selectedBoolean,
    DateTime? answeredAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedAnswerDto',
      'questionId': questionId,
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
      if (answeredAt != null) 'answeredAt': answeredAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedAnswerDto',
      'questionId': questionId,
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
      if (answeredAt != null) 'answeredAt': answeredAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedAnswerDtoImpl extends SavedAnswerDto {
  _SavedAnswerDtoImpl({
    required String questionId,
    String? selectedOptionId,
    bool? selectedBoolean,
    DateTime? answeredAt,
  }) : super._(
         questionId: questionId,
         selectedOptionId: selectedOptionId,
         selectedBoolean: selectedBoolean,
         answeredAt: answeredAt,
       );

  /// Returns a shallow copy of this [SavedAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedAnswerDto copyWith({
    String? questionId,
    Object? selectedOptionId = _Undefined,
    Object? selectedBoolean = _Undefined,
    DateTime? answeredAt = const _isc.$UndefinedDateTime(),
  }) {
    return SavedAnswerDto(
      questionId: questionId ?? this.questionId,
      selectedOptionId: selectedOptionId is String?
          ? selectedOptionId
          : this.selectedOptionId,
      selectedBoolean: selectedBoolean is bool?
          ? selectedBoolean
          : this.selectedBoolean,
      answeredAt: answeredAt is _isc.UndefinedSentinel
          ? this.answeredAt
          : answeredAt,
    );
  }
}
