/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:learnpulse_server/src/generated/protocol.dart' as _i8cyh6qv;
import 'package:serverpod/serverpod.dart' as _is;
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../concepts/models/concept_prerequisite.dart' as _i86endjv;
import '../../diagnosis/models/knowledge_gap.dart' as _iaxj0p9i;
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Server-only link recording a verified weak prerequisite relationship that
/// may affect a dependent concept's [KnowledgeGap].
abstract class KnowledgeGapRelationship
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  KnowledgeGapRelationship._({
    this.id,
    required this.knowledgeGapId,
    this.knowledgeGap,
    required this.prerequisiteConceptId,
    this.prerequisiteConcept,
    required this.dependentConceptId,
    this.dependentConcept,
    this.prerequisiteEdgeId,
    this.prerequisiteEdge,
    required this.prerequisiteBand,
    bool? isDirect,
    required this.reason,
    DateTime? createdAt,
  }) : isDirect = isDirect ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory KnowledgeGapRelationship({
    _is.UuidValue? id,
    required _is.UuidValue knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    required _is.UuidValue prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept,
    required _is.UuidValue dependentConceptId,
    _iirfap5y.Concept? dependentConcept,
    _is.UuidValue? prerequisiteEdgeId,
    _i86endjv.ConceptPrerequisite? prerequisiteEdge,
    required _idnk340j.MasteryBand prerequisiteBand,
    bool? isDirect,
    required String reason,
    DateTime? createdAt,
  }) = _KnowledgeGapRelationshipImpl;

  factory KnowledgeGapRelationship.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return KnowledgeGapRelationship(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      knowledgeGapId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['knowledgeGapId'],
      ),
      knowledgeGap: jsonSerialization['knowledgeGap'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iaxj0p9i.KnowledgeGap>(
              jsonSerialization['knowledgeGap'],
            ),
      prerequisiteConceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['prerequisiteConceptId'],
      ),
      prerequisiteConcept: jsonSerialization['prerequisiteConcept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['prerequisiteConcept'],
            ),
      dependentConceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['dependentConceptId'],
      ),
      dependentConcept: jsonSerialization['dependentConcept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['dependentConcept'],
            ),
      prerequisiteEdgeId: jsonSerialization['prerequisiteEdgeId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['prerequisiteEdgeId'],
            ),
      prerequisiteEdge: jsonSerialization['prerequisiteEdge'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i86endjv.ConceptPrerequisite>(
              jsonSerialization['prerequisiteEdge'],
            ),
      prerequisiteBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['prerequisiteBand'] as String),
      ),
      isDirect: jsonSerialization['isDirect'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDirect']),
      reason: jsonSerialization['reason'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = KnowledgeGapRelationshipTable();

  static const db = KnowledgeGapRelationshipRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue knowledgeGapId;

  _iaxj0p9i.KnowledgeGap? knowledgeGap;

  _is.UuidValue prerequisiteConceptId;

  _iirfap5y.Concept? prerequisiteConcept;

  _is.UuidValue dependentConceptId;

  _iirfap5y.Concept? dependentConcept;

  _is.UuidValue? prerequisiteEdgeId;

  _i86endjv.ConceptPrerequisite? prerequisiteEdge;

  _idnk340j.MasteryBand prerequisiteBand;

  bool isDirect;

  String reason;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [KnowledgeGapRelationship]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  KnowledgeGapRelationship copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedKnowledgeGapRelationship$knowledgeGap(),
    _is.UuidValue? prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept =
        const _UndefinedKnowledgeGapRelationship$prerequisiteConcept(),
    _is.UuidValue? dependentConceptId,
    _iirfap5y.Concept? dependentConcept =
        const _UndefinedKnowledgeGapRelationship$prerequisiteConcept(),
    _is.UuidValue? prerequisiteEdgeId = const _is.$UndefinedUuidValue(),
    _i86endjv.ConceptPrerequisite? prerequisiteEdge =
        const _UndefinedKnowledgeGapRelationship$prerequisiteEdge(),
    _idnk340j.MasteryBand? prerequisiteBand,
    bool? isDirect,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KnowledgeGapRelationship',
      if (id != null) 'id': id?.toJson(),
      'knowledgeGapId': knowledgeGapId.toJson(),
      if (knowledgeGap != null) 'knowledgeGap': knowledgeGap?.toJson(),
      'prerequisiteConceptId': prerequisiteConceptId.toJson(),
      if (prerequisiteConcept != null)
        'prerequisiteConcept': prerequisiteConcept?.toJson(),
      'dependentConceptId': dependentConceptId.toJson(),
      if (dependentConcept != null)
        'dependentConcept': dependentConcept?.toJson(),
      if (prerequisiteEdgeId != null)
        'prerequisiteEdgeId': prerequisiteEdgeId?.toJson(),
      if (prerequisiteEdge != null)
        'prerequisiteEdge': prerequisiteEdge?.toJson(),
      'prerequisiteBand': prerequisiteBand.toJson(),
      'isDirect': isDirect,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static KnowledgeGapRelationshipInclude include({
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _iirfap5y.ConceptInclude? prerequisiteConcept,
    _iirfap5y.ConceptInclude? dependentConcept,
    _i86endjv.ConceptPrerequisiteInclude? prerequisiteEdge,
  }) {
    return KnowledgeGapRelationshipInclude._(
      knowledgeGap: knowledgeGap,
      prerequisiteConcept: prerequisiteConcept,
      dependentConcept: dependentConcept,
      prerequisiteEdge: prerequisiteEdge,
    );
  }

  static KnowledgeGapRelationshipIncludeList includeList({
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    KnowledgeGapRelationshipInclude? include,
  }) {
    return KnowledgeGapRelationshipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedKnowledgeGapRelationship$knowledgeGap
    extends _is.UndefinedSentinel
    implements _iaxj0p9i.KnowledgeGap {
  const _UndefinedKnowledgeGapRelationship$knowledgeGap();
}

class _UndefinedKnowledgeGapRelationship$prerequisiteConcept
    extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedKnowledgeGapRelationship$prerequisiteConcept();
}

class _UndefinedKnowledgeGapRelationship$prerequisiteEdge
    extends _is.UndefinedSentinel
    implements _i86endjv.ConceptPrerequisite {
  const _UndefinedKnowledgeGapRelationship$prerequisiteEdge();
}

class _KnowledgeGapRelationshipImpl extends KnowledgeGapRelationship {
  _KnowledgeGapRelationshipImpl({
    _is.UuidValue? id,
    required _is.UuidValue knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    required _is.UuidValue prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept,
    required _is.UuidValue dependentConceptId,
    _iirfap5y.Concept? dependentConcept,
    _is.UuidValue? prerequisiteEdgeId,
    _i86endjv.ConceptPrerequisite? prerequisiteEdge,
    required _idnk340j.MasteryBand prerequisiteBand,
    bool? isDirect,
    required String reason,
    DateTime? createdAt,
  }) : super._(
         id: id,
         knowledgeGapId: knowledgeGapId,
         knowledgeGap: knowledgeGap,
         prerequisiteConceptId: prerequisiteConceptId,
         prerequisiteConcept: prerequisiteConcept,
         dependentConceptId: dependentConceptId,
         dependentConcept: dependentConcept,
         prerequisiteEdgeId: prerequisiteEdgeId,
         prerequisiteEdge: prerequisiteEdge,
         prerequisiteBand: prerequisiteBand,
         isDirect: isDirect,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [KnowledgeGapRelationship]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  KnowledgeGapRelationship copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedKnowledgeGapRelationship$knowledgeGap(),
    _is.UuidValue? prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept =
        const _UndefinedKnowledgeGapRelationship$prerequisiteConcept(),
    _is.UuidValue? dependentConceptId,
    _iirfap5y.Concept? dependentConcept =
        const _UndefinedKnowledgeGapRelationship$prerequisiteConcept(),
    _is.UuidValue? prerequisiteEdgeId = const _is.$UndefinedUuidValue(),
    _i86endjv.ConceptPrerequisite? prerequisiteEdge =
        const _UndefinedKnowledgeGapRelationship$prerequisiteEdge(),
    _idnk340j.MasteryBand? prerequisiteBand,
    bool? isDirect,
    String? reason,
    DateTime? createdAt,
  }) {
    return KnowledgeGapRelationship(
      id: id is _is.UndefinedSentinel ? this.id : id,
      knowledgeGapId: knowledgeGapId ?? this.knowledgeGapId,
      knowledgeGap: knowledgeGap is _is.UndefinedSentinel
          ? this.knowledgeGap?.copyWith()
          : knowledgeGap,
      prerequisiteConceptId:
          prerequisiteConceptId ?? this.prerequisiteConceptId,
      prerequisiteConcept: prerequisiteConcept is _is.UndefinedSentinel
          ? this.prerequisiteConcept?.copyWith()
          : prerequisiteConcept,
      dependentConceptId: dependentConceptId ?? this.dependentConceptId,
      dependentConcept: dependentConcept is _is.UndefinedSentinel
          ? this.dependentConcept?.copyWith()
          : dependentConcept,
      prerequisiteEdgeId: prerequisiteEdgeId is _is.UndefinedSentinel
          ? this.prerequisiteEdgeId
          : prerequisiteEdgeId,
      prerequisiteEdge: prerequisiteEdge is _is.UndefinedSentinel
          ? this.prerequisiteEdge?.copyWith()
          : prerequisiteEdge,
      prerequisiteBand: prerequisiteBand ?? this.prerequisiteBand,
      isDirect: isDirect ?? this.isDirect,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class KnowledgeGapRelationshipUpdateTable
    extends _is.UpdateTable<KnowledgeGapRelationshipTable> {
  KnowledgeGapRelationshipUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> knowledgeGapId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.knowledgeGapId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> prerequisiteConceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.prerequisiteConceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> dependentConceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.dependentConceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> prerequisiteEdgeId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.prerequisiteEdgeId,
    value,
  );

  _is.ColumnValue<_idnk340j.MasteryBand, _idnk340j.MasteryBand>
  prerequisiteBand(_idnk340j.MasteryBand value) => _is.ColumnValue(
    table.prerequisiteBand,
    value,
  );

  _is.ColumnValue<bool, bool> isDirect(bool value) => _is.ColumnValue(
    table.isDirect,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class KnowledgeGapRelationshipTable extends _is.Table<_is.UuidValue?> {
  KnowledgeGapRelationshipTable({super.tableRelation})
    : super(tableName: 'knowledge_gap_relationship') {
    updateTable = KnowledgeGapRelationshipUpdateTable(this);
    knowledgeGapId = _is.ColumnUuid(
      'knowledgeGapId',
      this,
    );
    prerequisiteConceptId = _is.ColumnUuid(
      'prerequisiteConceptId',
      this,
    );
    dependentConceptId = _is.ColumnUuid(
      'dependentConceptId',
      this,
    );
    prerequisiteEdgeId = _is.ColumnUuid(
      'prerequisiteEdgeId',
      this,
    );
    prerequisiteBand = _is.ColumnEnum(
      'prerequisiteBand',
      this,
      _is.EnumSerialization.byName,
    );
    isDirect = _is.ColumnBool(
      'isDirect',
      this,
      hasDefault: true,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final KnowledgeGapRelationshipUpdateTable updateTable;

  late final _is.ColumnUuid knowledgeGapId;

  _iaxj0p9i.KnowledgeGapTable? _knowledgeGap;

  late final _is.ColumnUuid prerequisiteConceptId;

  _iirfap5y.ConceptTable? _prerequisiteConcept;

  late final _is.ColumnUuid dependentConceptId;

  _iirfap5y.ConceptTable? _dependentConcept;

  late final _is.ColumnUuid prerequisiteEdgeId;

  _i86endjv.ConceptPrerequisiteTable? _prerequisiteEdge;

  late final _is.ColumnEnum<_idnk340j.MasteryBand> prerequisiteBand;

  late final _is.ColumnBool isDirect;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime createdAt;

  _iaxj0p9i.KnowledgeGapTable get knowledgeGap {
    if (_knowledgeGap != null) return _knowledgeGap!;
    _knowledgeGap = _is.createRelationTable(
      relationFieldName: 'knowledgeGap',
      field: KnowledgeGapRelationship.t.knowledgeGapId,
      foreignField: _iaxj0p9i.KnowledgeGap.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iaxj0p9i.KnowledgeGapTable(tableRelation: foreignTableRelation),
    );
    return _knowledgeGap!;
  }

  _iirfap5y.ConceptTable get prerequisiteConcept {
    if (_prerequisiteConcept != null) return _prerequisiteConcept!;
    _prerequisiteConcept = _is.createRelationTable(
      relationFieldName: 'prerequisiteConcept',
      field: KnowledgeGapRelationship.t.prerequisiteConceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _prerequisiteConcept!;
  }

  _iirfap5y.ConceptTable get dependentConcept {
    if (_dependentConcept != null) return _dependentConcept!;
    _dependentConcept = _is.createRelationTable(
      relationFieldName: 'dependentConcept',
      field: KnowledgeGapRelationship.t.dependentConceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _dependentConcept!;
  }

  _i86endjv.ConceptPrerequisiteTable get prerequisiteEdge {
    if (_prerequisiteEdge != null) return _prerequisiteEdge!;
    _prerequisiteEdge = _is.createRelationTable(
      relationFieldName: 'prerequisiteEdge',
      field: KnowledgeGapRelationship.t.prerequisiteEdgeId,
      foreignField: _i86endjv.ConceptPrerequisite.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _i86endjv.ConceptPrerequisiteTable(
        tableRelation: foreignTableRelation,
      ),
    );
    return _prerequisiteEdge!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    knowledgeGapId,
    prerequisiteConceptId,
    dependentConceptId,
    prerequisiteEdgeId,
    prerequisiteBand,
    isDirect,
    reason,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'knowledgeGap') {
      return knowledgeGap;
    }
    if (relationField == 'prerequisiteConcept') {
      return prerequisiteConcept;
    }
    if (relationField == 'dependentConcept') {
      return dependentConcept;
    }
    if (relationField == 'prerequisiteEdge') {
      return prerequisiteEdge;
    }
    return null;
  }
}

class KnowledgeGapRelationshipInclude extends _is.IncludeObject {
  KnowledgeGapRelationshipInclude._({
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _iirfap5y.ConceptInclude? prerequisiteConcept,
    _iirfap5y.ConceptInclude? dependentConcept,
    _i86endjv.ConceptPrerequisiteInclude? prerequisiteEdge,
  }) {
    _knowledgeGap = knowledgeGap;
    _prerequisiteConcept = prerequisiteConcept;
    _dependentConcept = dependentConcept;
    _prerequisiteEdge = prerequisiteEdge;
  }

  _iaxj0p9i.KnowledgeGapInclude? _knowledgeGap;

  _iirfap5y.ConceptInclude? _prerequisiteConcept;

  _iirfap5y.ConceptInclude? _dependentConcept;

  _i86endjv.ConceptPrerequisiteInclude? _prerequisiteEdge;

  @override
  Map<String, _is.Include?> get includes => {
    'knowledgeGap': _knowledgeGap,
    'prerequisiteConcept': _prerequisiteConcept,
    'dependentConcept': _dependentConcept,
    'prerequisiteEdge': _prerequisiteEdge,
  };

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGapRelationship.t;
}

class KnowledgeGapRelationshipIncludeList extends _is.IncludeList {
  KnowledgeGapRelationshipIncludeList._({
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KnowledgeGapRelationship.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGapRelationship.t;
}

class KnowledgeGapRelationshipRepository {
  const KnowledgeGapRelationshipRepository._();

  final attachRow = const KnowledgeGapRelationshipAttachRowRepository._();

  final detachRow = const KnowledgeGapRelationshipDetachRowRepository._();

  /// Returns a list of [KnowledgeGapRelationship]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<KnowledgeGapRelationship>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapRelationshipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<KnowledgeGapRelationship>(
      where: where?.call(KnowledgeGapRelationship.t),
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [KnowledgeGapRelationship]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `KnowledgeGapRelationship.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<KnowledgeGapRelationship>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    KnowledgeGapRelationshipInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<KnowledgeGapRelationship>(
      where: where?.call(KnowledgeGapRelationship.t),
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [KnowledgeGapRelationship] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<KnowledgeGapRelationship?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapRelationshipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<KnowledgeGapRelationship>(
      where: where?.call(KnowledgeGapRelationship.t),
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [KnowledgeGapRelationship] by its [id] or null if no such row exists.
  Future<KnowledgeGapRelationship?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    KnowledgeGapRelationshipInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<KnowledgeGapRelationship>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [KnowledgeGapRelationship]s in the list and returns the inserted rows.
  ///
  /// The returned [KnowledgeGapRelationship]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> insert(
    _is.DatabaseSession session,
    List<KnowledgeGapRelationship> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<KnowledgeGapRelationship>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [KnowledgeGapRelationship] and returns the inserted row.
  ///
  /// The returned [KnowledgeGapRelationship] will have its `id` field set.
  Future<KnowledgeGapRelationship> insertRow(
    _is.DatabaseSession session,
    KnowledgeGapRelationship row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<KnowledgeGapRelationship>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [KnowledgeGapRelationship]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [KnowledgeGapRelationship]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> upsert(
    _is.DatabaseSession session,
    List<KnowledgeGapRelationship> rows, {
    required _is.ColumnSelections<KnowledgeGapRelationshipTable>
    conflictColumns,
    _is.ColumnSelections<KnowledgeGapRelationshipTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<KnowledgeGapRelationship>(
      rows,
      conflictColumns: conflictColumns(KnowledgeGapRelationship.t),
      updateColumns: updateColumns?.call(KnowledgeGapRelationship.t),
      updateWhere: updateWhere?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [KnowledgeGapRelationship] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [KnowledgeGapRelationship] will have its `id` field set.
  Future<KnowledgeGapRelationship?> upsertRow(
    _is.DatabaseSession session,
    KnowledgeGapRelationship row, {
    required _is.ColumnSelections<KnowledgeGapRelationshipTable>
    conflictColumns,
    _is.ColumnSelections<KnowledgeGapRelationshipTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<KnowledgeGapRelationship>(
      row,
      conflictColumns: conflictColumns(KnowledgeGapRelationship.t),
      updateColumns: updateColumns?.call(KnowledgeGapRelationship.t),
      updateWhere: updateWhere?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGapRelationship]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> update(
    _is.DatabaseSession session,
    List<KnowledgeGapRelationship> rows, {
    _is.ColumnSelections<KnowledgeGapRelationshipTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<KnowledgeGapRelationship>(
      rows,
      columns: columns?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [KnowledgeGapRelationship]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KnowledgeGapRelationship> updateRow(
    _is.DatabaseSession session,
    KnowledgeGapRelationship row, {
    _is.ColumnSelections<KnowledgeGapRelationshipTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<KnowledgeGapRelationship>(
      row,
      columns: columns?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KnowledgeGapRelationship] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<KnowledgeGapRelationship?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<KnowledgeGapRelationshipUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<KnowledgeGapRelationship>(
      id,
      columnValues: columnValues(KnowledgeGapRelationship.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGapRelationship]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<KnowledgeGapRelationshipUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<KnowledgeGapRelationship>(
      columnValues: columnValues(KnowledgeGapRelationship.t.updateTable),
      where: where(KnowledgeGapRelationship.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [KnowledgeGapRelationship]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> delete(
    _is.DatabaseSession session,
    List<KnowledgeGapRelationship> rows, {
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<KnowledgeGapRelationship>(
      rows,
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [KnowledgeGapRelationship].
  Future<KnowledgeGapRelationship> deleteRow(
    _is.DatabaseSession session,
    KnowledgeGapRelationship row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KnowledgeGapRelationship>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapRelationship>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable> where,
    _is.OrderByBuilder<KnowledgeGapRelationshipTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapRelationshipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<KnowledgeGapRelationship>(
      where: where(KnowledgeGapRelationship.t),
      orderBy: orderBy?.call(KnowledgeGapRelationship.t),
      orderByList: orderByList?.call(KnowledgeGapRelationship.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<KnowledgeGapRelationship>(
      where: where?.call(KnowledgeGapRelationship.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [KnowledgeGapRelationship] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapRelationshipTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<KnowledgeGapRelationship>(
      where: where(KnowledgeGapRelationship.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class KnowledgeGapRelationshipAttachRowRepository {
  const KnowledgeGapRelationshipAttachRowRepository._();

  /// Creates a relation between the given [KnowledgeGapRelationship] and [KnowledgeGap]
  /// by setting the [KnowledgeGapRelationship]'s foreign key `knowledgeGapId` to refer to the [KnowledgeGap].
  Future<void> knowledgeGap(
    _is.DatabaseSession session,
    KnowledgeGapRelationship knowledgeGapRelationship,
    _iaxj0p9i.KnowledgeGap knowledgeGap, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapRelationship.id == null) {
      throw ArgumentError.notNull('knowledgeGapRelationship.id');
    }
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }

    var $knowledgeGapRelationship = knowledgeGapRelationship.copyWith(
      knowledgeGapId: knowledgeGap.id,
    );
    await session.db.updateRow<KnowledgeGapRelationship>(
      $knowledgeGapRelationship,
      columns: [KnowledgeGapRelationship.t.knowledgeGapId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapRelationship] and [Concept]
  /// by setting the [KnowledgeGapRelationship]'s foreign key `prerequisiteConceptId` to refer to the [Concept].
  Future<void> prerequisiteConcept(
    _is.DatabaseSession session,
    KnowledgeGapRelationship knowledgeGapRelationship,
    _iirfap5y.Concept prerequisiteConcept, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapRelationship.id == null) {
      throw ArgumentError.notNull('knowledgeGapRelationship.id');
    }
    if (prerequisiteConcept.id == null) {
      throw ArgumentError.notNull('prerequisiteConcept.id');
    }

    var $knowledgeGapRelationship = knowledgeGapRelationship.copyWith(
      prerequisiteConceptId: prerequisiteConcept.id,
    );
    await session.db.updateRow<KnowledgeGapRelationship>(
      $knowledgeGapRelationship,
      columns: [KnowledgeGapRelationship.t.prerequisiteConceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapRelationship] and [Concept]
  /// by setting the [KnowledgeGapRelationship]'s foreign key `dependentConceptId` to refer to the [Concept].
  Future<void> dependentConcept(
    _is.DatabaseSession session,
    KnowledgeGapRelationship knowledgeGapRelationship,
    _iirfap5y.Concept dependentConcept, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapRelationship.id == null) {
      throw ArgumentError.notNull('knowledgeGapRelationship.id');
    }
    if (dependentConcept.id == null) {
      throw ArgumentError.notNull('dependentConcept.id');
    }

    var $knowledgeGapRelationship = knowledgeGapRelationship.copyWith(
      dependentConceptId: dependentConcept.id,
    );
    await session.db.updateRow<KnowledgeGapRelationship>(
      $knowledgeGapRelationship,
      columns: [KnowledgeGapRelationship.t.dependentConceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapRelationship] and [ConceptPrerequisite]
  /// by setting the [KnowledgeGapRelationship]'s foreign key `prerequisiteEdgeId` to refer to the [ConceptPrerequisite].
  Future<void> prerequisiteEdge(
    _is.DatabaseSession session,
    KnowledgeGapRelationship knowledgeGapRelationship,
    _i86endjv.ConceptPrerequisite prerequisiteEdge, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapRelationship.id == null) {
      throw ArgumentError.notNull('knowledgeGapRelationship.id');
    }
    if (prerequisiteEdge.id == null) {
      throw ArgumentError.notNull('prerequisiteEdge.id');
    }

    var $knowledgeGapRelationship = knowledgeGapRelationship.copyWith(
      prerequisiteEdgeId: prerequisiteEdge.id,
    );
    await session.db.updateRow<KnowledgeGapRelationship>(
      $knowledgeGapRelationship,
      columns: [KnowledgeGapRelationship.t.prerequisiteEdgeId],
      transaction: transaction,
    );
  }
}

class KnowledgeGapRelationshipDetachRowRepository {
  const KnowledgeGapRelationshipDetachRowRepository._();

  /// Detaches the relation between this [KnowledgeGapRelationship] and the [ConceptPrerequisite] set in `prerequisiteEdge`
  /// by setting the [KnowledgeGapRelationship]'s foreign key `prerequisiteEdgeId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> prerequisiteEdge(
    _is.DatabaseSession session,
    KnowledgeGapRelationship knowledgeGapRelationship, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapRelationship.id == null) {
      throw ArgumentError.notNull('knowledgeGapRelationship.id');
    }

    var $knowledgeGapRelationship = knowledgeGapRelationship.copyWith(
      prerequisiteEdgeId: null,
    );
    await session.db.updateRow<KnowledgeGapRelationship>(
      $knowledgeGapRelationship,
      columns: [KnowledgeGapRelationship.t.prerequisiteEdgeId],
      transaction: transaction,
    );
  }
}
