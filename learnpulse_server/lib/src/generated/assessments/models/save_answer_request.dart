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
import 'package:serverpod/serverpod.dart' as _is;

/// Student answer payload. Never accepts correctness flags or awarded marks.
abstract class SaveAnswerRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SaveAnswerRequest._({
    this.selectedOptionId,
    this.selectedBoolean,
  });

  factory SaveAnswerRequest({
    String? selectedOptionId,
    bool? selectedBoolean,
  }) = _SaveAnswerRequestImpl;

  factory SaveAnswerRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return SaveAnswerRequest(
      selectedOptionId: jsonSerialization['selectedOptionId'] as String?,
      selectedBoolean: jsonSerialization['selectedBoolean'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['selectedBoolean'],
            ),
    );
  }

  String? selectedOptionId;

  bool? selectedBoolean;

  /// Returns a shallow copy of this [SaveAnswerRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SaveAnswerRequest copyWith({
    String? selectedOptionId,
    bool? selectedBoolean,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SaveAnswerRequest',
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SaveAnswerRequest',
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SaveAnswerRequestImpl extends SaveAnswerRequest {
  _SaveAnswerRequestImpl({
    String? selectedOptionId,
    bool? selectedBoolean,
  }) : super._(
         selectedOptionId: selectedOptionId,
         selectedBoolean: selectedBoolean,
       );

  /// Returns a shallow copy of this [SaveAnswerRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SaveAnswerRequest copyWith({
    Object? selectedOptionId = _Undefined,
    Object? selectedBoolean = _Undefined,
  }) {
    return SaveAnswerRequest(
      selectedOptionId: selectedOptionId is String?
          ? selectedOptionId
          : this.selectedOptionId,
      selectedBoolean: selectedBoolean is bool?
          ? selectedBoolean
          : this.selectedBoolean,
    );
  }
}
