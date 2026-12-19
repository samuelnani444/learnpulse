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

/// Teacher-only question option including `isCorrect` for draft review.
abstract class TeacherQuestionOptionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherQuestionOptionDto._({
    required this.optionId,
    required this.optionText,
    required this.optionOrder,
    required this.isCorrect,
  });

  factory TeacherQuestionOptionDto({
    required String optionId,
    required String optionText,
    required int optionOrder,
    required bool isCorrect,
  }) = _TeacherQuestionOptionDtoImpl;

  factory TeacherQuestionOptionDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherQuestionOptionDto(
      optionId: jsonSerialization['optionId'] as String,
      optionText: jsonSerialization['optionText'] as String,
      optionOrder: jsonSerialization['optionOrder'] as int,
      isCorrect: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrect'],
      ),
    );
  }

  String optionId;

  String optionText;

  int optionOrder;

  bool isCorrect;

  /// Returns a shallow copy of this [TeacherQuestionOptionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherQuestionOptionDto copyWith({
    String? optionId,
    String? optionText,
    int? optionOrder,
    bool? isCorrect,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherQuestionOptionDto',
      'optionId': optionId,
      'optionText': optionText,
      'optionOrder': optionOrder,
      'isCorrect': isCorrect,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherQuestionOptionDto',
      'optionId': optionId,
      'optionText': optionText,
      'optionOrder': optionOrder,
      'isCorrect': isCorrect,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherQuestionOptionDtoImpl extends TeacherQuestionOptionDto {
  _TeacherQuestionOptionDtoImpl({
    required String optionId,
    required String optionText,
    required int optionOrder,
    required bool isCorrect,
  }) : super._(
         optionId: optionId,
         optionText: optionText,
         optionOrder: optionOrder,
         isCorrect: isCorrect,
       );

  /// Returns a shallow copy of this [TeacherQuestionOptionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherQuestionOptionDto copyWith({
    String? optionId,
    String? optionText,
    int? optionOrder,
    bool? isCorrect,
  }) {
    return TeacherQuestionOptionDto(
      optionId: optionId ?? this.optionId,
      optionText: optionText ?? this.optionText,
      optionOrder: optionOrder ?? this.optionOrder,
      isCorrect: isCorrect ?? this.isCorrect,
    );
  }
}
