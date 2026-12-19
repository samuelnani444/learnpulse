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
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Client-safe description of a weak prerequisite linked to a dependent gap.
abstract class PrerequisiteGapLinkDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PrerequisiteGapLinkDto._({
    required this.prerequisiteConceptId,
    required this.prerequisiteConceptName,
    required this.dependentConceptId,
    required this.dependentConceptName,
    required this.prerequisiteBand,
    required this.isDirect,
    required this.reason,
  });

  factory PrerequisiteGapLinkDto({
    required String prerequisiteConceptId,
    required String prerequisiteConceptName,
    required String dependentConceptId,
    required String dependentConceptName,
    required _idnk340j.MasteryBand prerequisiteBand,
    required bool isDirect,
    required String reason,
  }) = _PrerequisiteGapLinkDtoImpl;

  factory PrerequisiteGapLinkDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PrerequisiteGapLinkDto(
      prerequisiteConceptId:
          jsonSerialization['prerequisiteConceptId'] as String,
      prerequisiteConceptName:
          jsonSerialization['prerequisiteConceptName'] as String,
      dependentConceptId: jsonSerialization['dependentConceptId'] as String,
      dependentConceptName: jsonSerialization['dependentConceptName'] as String,
      prerequisiteBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['prerequisiteBand'] as String),
      ),
      isDirect: _isc.BoolJsonExtension.fromJson(jsonSerialization['isDirect']),
      reason: jsonSerialization['reason'] as String,
    );
  }

  String prerequisiteConceptId;

  String prerequisiteConceptName;

  String dependentConceptId;

  String dependentConceptName;

  _idnk340j.MasteryBand prerequisiteBand;

  bool isDirect;

  String reason;

  /// Returns a shallow copy of this [PrerequisiteGapLinkDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PrerequisiteGapLinkDto copyWith({
    String? prerequisiteConceptId,
    String? prerequisiteConceptName,
    String? dependentConceptId,
    String? dependentConceptName,
    _idnk340j.MasteryBand? prerequisiteBand,
    bool? isDirect,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PrerequisiteGapLinkDto',
      'prerequisiteConceptId': prerequisiteConceptId,
      'prerequisiteConceptName': prerequisiteConceptName,
      'dependentConceptId': dependentConceptId,
      'dependentConceptName': dependentConceptName,
      'prerequisiteBand': prerequisiteBand.toJson(),
      'isDirect': isDirect,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PrerequisiteGapLinkDto',
      'prerequisiteConceptId': prerequisiteConceptId,
      'prerequisiteConceptName': prerequisiteConceptName,
      'dependentConceptId': dependentConceptId,
      'dependentConceptName': dependentConceptName,
      'prerequisiteBand': prerequisiteBand.toJson(),
      'isDirect': isDirect,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PrerequisiteGapLinkDtoImpl extends PrerequisiteGapLinkDto {
  _PrerequisiteGapLinkDtoImpl({
    required String prerequisiteConceptId,
    required String prerequisiteConceptName,
    required String dependentConceptId,
    required String dependentConceptName,
    required _idnk340j.MasteryBand prerequisiteBand,
    required bool isDirect,
    required String reason,
  }) : super._(
         prerequisiteConceptId: prerequisiteConceptId,
         prerequisiteConceptName: prerequisiteConceptName,
         dependentConceptId: dependentConceptId,
         dependentConceptName: dependentConceptName,
         prerequisiteBand: prerequisiteBand,
         isDirect: isDirect,
         reason: reason,
       );

  /// Returns a shallow copy of this [PrerequisiteGapLinkDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PrerequisiteGapLinkDto copyWith({
    String? prerequisiteConceptId,
    String? prerequisiteConceptName,
    String? dependentConceptId,
    String? dependentConceptName,
    _idnk340j.MasteryBand? prerequisiteBand,
    bool? isDirect,
    String? reason,
  }) {
    return PrerequisiteGapLinkDto(
      prerequisiteConceptId:
          prerequisiteConceptId ?? this.prerequisiteConceptId,
      prerequisiteConceptName:
          prerequisiteConceptName ?? this.prerequisiteConceptName,
      dependentConceptId: dependentConceptId ?? this.dependentConceptId,
      dependentConceptName: dependentConceptName ?? this.dependentConceptName,
      prerequisiteBand: prerequisiteBand ?? this.prerequisiteBand,
      isDirect: isDirect ?? this.isDirect,
      reason: reason ?? this.reason,
    );
  }
}
