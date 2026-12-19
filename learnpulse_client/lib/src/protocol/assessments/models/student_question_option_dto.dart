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

/// Student-safe multiple-choice option omitting `isCorrect`.
abstract class StudentQuestionOptionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentQuestionOptionDto._({
    required this.optionId,
    required this.optionText,
    required this.optionOrder,
  });

  factory StudentQuestionOptionDto({
    required String optionId,
    required String optionText,
    required int optionOrder,
  }) = _StudentQuestionOptionDtoImpl;

  factory StudentQuestionOptionDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentQuestionOptionDto(
      optionId: jsonSerialization['optionId'] as String,
      optionText: jsonSerialization['optionText'] as String,
      optionOrder: jsonSerialization['optionOrder'] as int,
    );
  }

  String optionId;

  String optionText;

  int optionOrder;

  /// Returns a shallow copy of this [StudentQuestionOptionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentQuestionOptionDto copyWith({
    String? optionId,
    String? optionText,
    int? optionOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentQuestionOptionDto',
      'optionId': optionId,
      'optionText': optionText,
      'optionOrder': optionOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentQuestionOptionDto',
      'optionId': optionId,
      'optionText': optionText,
      'optionOrder': optionOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StudentQuestionOptionDtoImpl extends StudentQuestionOptionDto {
  _StudentQuestionOptionDtoImpl({
    required String optionId,
    required String optionText,
    required int optionOrder,
  }) : super._(
         optionId: optionId,
         optionText: optionText,
         optionOrder: optionOrder,
       );

  /// Returns a shallow copy of this [StudentQuestionOptionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentQuestionOptionDto copyWith({
    String? optionId,
    String? optionText,
    int? optionOrder,
  }) {
    return StudentQuestionOptionDto(
      optionId: optionId ?? this.optionId,
      optionText: optionText ?? this.optionText,
      optionOrder: optionOrder ?? this.optionOrder,
    );
  }
}
