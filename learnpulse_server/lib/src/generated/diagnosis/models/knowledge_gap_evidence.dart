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
import '../../assessments/models/assessment_attempt.dart' as _i51i7e4f;
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../diagnosis/models/gap_evidence_type.dart' as _i88ujp7x;
import '../../diagnosis/models/knowledge_gap.dart' as _iaxj0p9i;
import '../../mastery/models/mastery_snapshot.dart' as _ithwqw8e;

/// Server-only evidence item linking a [KnowledgeGap] to persisted mastery or
/// assessment attempt records.
abstract class KnowledgeGapEvidence
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  KnowledgeGapEvidence._({
    this.id,
    required this.knowledgeGapId,
    this.knowledgeGap,
    this.masterySnapshotId,
    this.masterySnapshot,
    this.relatedAttemptId,
    this.relatedAttempt,
    required this.conceptId,
    this.concept,
    required this.evidenceType,
    required this.description,
    required this.evidenceTimestamp,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory KnowledgeGapEvidence({
    _is.UuidValue? id,
    required _is.UuidValue knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    _is.UuidValue? masterySnapshotId,
    _ithwqw8e.MasterySnapshot? masterySnapshot,
    _is.UuidValue? relatedAttemptId,
    _i51i7e4f.AssessmentAttempt? relatedAttempt,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _i88ujp7x.GapEvidenceType evidenceType,
    required String description,
    required DateTime evidenceTimestamp,
    DateTime? createdAt,
  }) = _KnowledgeGapEvidenceImpl;

  factory KnowledgeGapEvidence.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return KnowledgeGapEvidence(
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
      masterySnapshotId: jsonSerialization['masterySnapshotId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['masterySnapshotId'],
            ),
      masterySnapshot: jsonSerialization['masterySnapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['masterySnapshot'],
            ),
      relatedAttemptId: jsonSerialization['relatedAttemptId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedAttemptId'],
            ),
      relatedAttempt: jsonSerialization['relatedAttempt'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i51i7e4f.AssessmentAttempt>(
              jsonSerialization['relatedAttempt'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      evidenceType: _i88ujp7x.GapEvidenceType.fromJson(
        (jsonSerialization['evidenceType'] as String),
      ),
      description: jsonSerialization['description'] as String,
      evidenceTimestamp: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['evidenceTimestamp'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = KnowledgeGapEvidenceTable();

  static const db = KnowledgeGapEvidenceRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue knowledgeGapId;

  _iaxj0p9i.KnowledgeGap? knowledgeGap;

  _is.UuidValue? masterySnapshotId;

  _ithwqw8e.MasterySnapshot? masterySnapshot;

  _is.UuidValue? relatedAttemptId;

  _i51i7e4f.AssessmentAttempt? relatedAttempt;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _i88ujp7x.GapEvidenceType evidenceType;

  String description;

  DateTime evidenceTimestamp;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [KnowledgeGapEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  KnowledgeGapEvidence copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedKnowledgeGapEvidence$knowledgeGap(),
    _is.UuidValue? masterySnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? masterySnapshot =
        const _UndefinedKnowledgeGapEvidence$masterySnapshot(),
    _is.UuidValue? relatedAttemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? relatedAttempt =
        const _UndefinedKnowledgeGapEvidence$relatedAttempt(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedKnowledgeGapEvidence$concept(),
    _i88ujp7x.GapEvidenceType? evidenceType,
    String? description,
    DateTime? evidenceTimestamp,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KnowledgeGapEvidence',
      if (id != null) 'id': id?.toJson(),
      'knowledgeGapId': knowledgeGapId.toJson(),
      if (knowledgeGap != null) 'knowledgeGap': knowledgeGap?.toJson(),
      if (masterySnapshotId != null)
        'masterySnapshotId': masterySnapshotId?.toJson(),
      if (masterySnapshot != null) 'masterySnapshot': masterySnapshot?.toJson(),
      if (relatedAttemptId != null)
        'relatedAttemptId': relatedAttemptId?.toJson(),
      if (relatedAttempt != null) 'relatedAttempt': relatedAttempt?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'evidenceType': evidenceType.toJson(),
      'description': description,
      'evidenceTimestamp': evidenceTimestamp.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static KnowledgeGapEvidenceInclude include({
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _ithwqw8e.MasterySnapshotInclude? masterySnapshot,
    _i51i7e4f.AssessmentAttemptInclude? relatedAttempt,
    _iirfap5y.ConceptInclude? concept,
  }) {
    return KnowledgeGapEvidenceInclude._(
      knowledgeGap: knowledgeGap,
      masterySnapshot: masterySnapshot,
      relatedAttempt: relatedAttempt,
      concept: concept,
    );
  }

  static KnowledgeGapEvidenceIncludeList includeList({
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    KnowledgeGapEvidenceInclude? include,
  }) {
    return KnowledgeGapEvidenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedKnowledgeGapEvidence$knowledgeGap extends _is.UndefinedSentinel
    implements _iaxj0p9i.KnowledgeGap {
  const _UndefinedKnowledgeGapEvidence$knowledgeGap();
}

class _UndefinedKnowledgeGapEvidence$masterySnapshot
    extends _is.UndefinedSentinel
    implements _ithwqw8e.MasterySnapshot {
  const _UndefinedKnowledgeGapEvidence$masterySnapshot();
}

class _UndefinedKnowledgeGapEvidence$relatedAttempt
    extends _is.UndefinedSentinel
    implements _i51i7e4f.AssessmentAttempt {
  const _UndefinedKnowledgeGapEvidence$relatedAttempt();
}

class _UndefinedKnowledgeGapEvidence$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedKnowledgeGapEvidence$concept();
}

class _KnowledgeGapEvidenceImpl extends KnowledgeGapEvidence {
  _KnowledgeGapEvidenceImpl({
    _is.UuidValue? id,
    required _is.UuidValue knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    _is.UuidValue? masterySnapshotId,
    _ithwqw8e.MasterySnapshot? masterySnapshot,
    _is.UuidValue? relatedAttemptId,
    _i51i7e4f.AssessmentAttempt? relatedAttempt,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _i88ujp7x.GapEvidenceType evidenceType,
    required String description,
    required DateTime evidenceTimestamp,
    DateTime? createdAt,
  }) : super._(
         id: id,
         knowledgeGapId: knowledgeGapId,
         knowledgeGap: knowledgeGap,
         masterySnapshotId: masterySnapshotId,
         masterySnapshot: masterySnapshot,
         relatedAttemptId: relatedAttemptId,
         relatedAttempt: relatedAttempt,
         conceptId: conceptId,
         concept: concept,
         evidenceType: evidenceType,
         description: description,
         evidenceTimestamp: evidenceTimestamp,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [KnowledgeGapEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  KnowledgeGapEvidence copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedKnowledgeGapEvidence$knowledgeGap(),
    _is.UuidValue? masterySnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? masterySnapshot =
        const _UndefinedKnowledgeGapEvidence$masterySnapshot(),
    _is.UuidValue? relatedAttemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? relatedAttempt =
        const _UndefinedKnowledgeGapEvidence$relatedAttempt(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedKnowledgeGapEvidence$concept(),
    _i88ujp7x.GapEvidenceType? evidenceType,
    String? description,
    DateTime? evidenceTimestamp,
    DateTime? createdAt,
  }) {
    return KnowledgeGapEvidence(
      id: id is _is.UndefinedSentinel ? this.id : id,
      knowledgeGapId: knowledgeGapId ?? this.knowledgeGapId,
      knowledgeGap: knowledgeGap is _is.UndefinedSentinel
          ? this.knowledgeGap?.copyWith()
          : knowledgeGap,
      masterySnapshotId: masterySnapshotId is _is.UndefinedSentinel
          ? this.masterySnapshotId
          : masterySnapshotId,
      masterySnapshot: masterySnapshot is _is.UndefinedSentinel
          ? this.masterySnapshot?.copyWith()
          : masterySnapshot,
      relatedAttemptId: relatedAttemptId is _is.UndefinedSentinel
          ? this.relatedAttemptId
          : relatedAttemptId,
      relatedAttempt: relatedAttempt is _is.UndefinedSentinel
          ? this.relatedAttempt?.copyWith()
          : relatedAttempt,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      evidenceType: evidenceType ?? this.evidenceType,
      description: description ?? this.description,
      evidenceTimestamp: evidenceTimestamp ?? this.evidenceTimestamp,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class KnowledgeGapEvidenceUpdateTable
    extends _is.UpdateTable<KnowledgeGapEvidenceTable> {
  KnowledgeGapEvidenceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> knowledgeGapId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.knowledgeGapId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> masterySnapshotId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.masterySnapshotId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedAttemptId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedAttemptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_i88ujp7x.GapEvidenceType, _i88ujp7x.GapEvidenceType>
  evidenceType(_i88ujp7x.GapEvidenceType value) => _is.ColumnValue(
    table.evidenceType,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> evidenceTimestamp(DateTime value) =>
      _is.ColumnValue(
        table.evidenceTimestamp,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class KnowledgeGapEvidenceTable extends _is.Table<_is.UuidValue?> {
  KnowledgeGapEvidenceTable({super.tableRelation})
    : super(tableName: 'knowledge_gap_evidence') {
    updateTable = KnowledgeGapEvidenceUpdateTable(this);
    knowledgeGapId = _is.ColumnUuid(
      'knowledgeGapId',
      this,
    );
    masterySnapshotId = _is.ColumnUuid(
      'masterySnapshotId',
      this,
    );
    relatedAttemptId = _is.ColumnUuid(
      'relatedAttemptId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    evidenceType = _is.ColumnEnum(
      'evidenceType',
      this,
      _is.EnumSerialization.byName,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    evidenceTimestamp = _is.ColumnDateTime(
      'evidenceTimestamp',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final KnowledgeGapEvidenceUpdateTable updateTable;

  late final _is.ColumnUuid knowledgeGapId;

  _iaxj0p9i.KnowledgeGapTable? _knowledgeGap;

  late final _is.ColumnUuid masterySnapshotId;

  _ithwqw8e.MasterySnapshotTable? _masterySnapshot;

  late final _is.ColumnUuid relatedAttemptId;

  _i51i7e4f.AssessmentAttemptTable? _relatedAttempt;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnEnum<_i88ujp7x.GapEvidenceType> evidenceType;

  late final _is.ColumnString description;

  late final _is.ColumnDateTime evidenceTimestamp;

  late final _is.ColumnDateTime createdAt;

  _iaxj0p9i.KnowledgeGapTable get knowledgeGap {
    if (_knowledgeGap != null) return _knowledgeGap!;
    _knowledgeGap = _is.createRelationTable(
      relationFieldName: 'knowledgeGap',
      field: KnowledgeGapEvidence.t.knowledgeGapId,
      foreignField: _iaxj0p9i.KnowledgeGap.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iaxj0p9i.KnowledgeGapTable(tableRelation: foreignTableRelation),
    );
    return _knowledgeGap!;
  }

  _ithwqw8e.MasterySnapshotTable get masterySnapshot {
    if (_masterySnapshot != null) return _masterySnapshot!;
    _masterySnapshot = _is.createRelationTable(
      relationFieldName: 'masterySnapshot',
      field: KnowledgeGapEvidence.t.masterySnapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _masterySnapshot!;
  }

  _i51i7e4f.AssessmentAttemptTable get relatedAttempt {
    if (_relatedAttempt != null) return _relatedAttempt!;
    _relatedAttempt = _is.createRelationTable(
      relationFieldName: 'relatedAttempt',
      field: KnowledgeGapEvidence.t.relatedAttemptId,
      foreignField: _i51i7e4f.AssessmentAttempt.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i51i7e4f.AssessmentAttemptTable(tableRelation: foreignTableRelation),
    );
    return _relatedAttempt!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: KnowledgeGapEvidence.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    knowledgeGapId,
    masterySnapshotId,
    relatedAttemptId,
    conceptId,
    evidenceType,
    description,
    evidenceTimestamp,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'knowledgeGap') {
      return knowledgeGap;
    }
    if (relationField == 'masterySnapshot') {
      return masterySnapshot;
    }
    if (relationField == 'relatedAttempt') {
      return relatedAttempt;
    }
    if (relationField == 'concept') {
      return concept;
    }
    return null;
  }
}

class KnowledgeGapEvidenceInclude extends _is.IncludeObject {
  KnowledgeGapEvidenceInclude._({
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _ithwqw8e.MasterySnapshotInclude? masterySnapshot,
    _i51i7e4f.AssessmentAttemptInclude? relatedAttempt,
    _iirfap5y.ConceptInclude? concept,
  }) {
    _knowledgeGap = knowledgeGap;
    _masterySnapshot = masterySnapshot;
    _relatedAttempt = relatedAttempt;
    _concept = concept;
  }

  _iaxj0p9i.KnowledgeGapInclude? _knowledgeGap;

  _ithwqw8e.MasterySnapshotInclude? _masterySnapshot;

  _i51i7e4f.AssessmentAttemptInclude? _relatedAttempt;

  _iirfap5y.ConceptInclude? _concept;

  @override
  Map<String, _is.Include?> get includes => {
    'knowledgeGap': _knowledgeGap,
    'masterySnapshot': _masterySnapshot,
    'relatedAttempt': _relatedAttempt,
    'concept': _concept,
  };

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGapEvidence.t;
}

class KnowledgeGapEvidenceIncludeList extends _is.IncludeList {
  KnowledgeGapEvidenceIncludeList._({
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KnowledgeGapEvidence.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => KnowledgeGapEvidence.t;
}

class KnowledgeGapEvidenceRepository {
  const KnowledgeGapEvidenceRepository._();

  final attachRow = const KnowledgeGapEvidenceAttachRowRepository._();

  final detachRow = const KnowledgeGapEvidenceDetachRowRepository._();

  /// Returns a list of [KnowledgeGapEvidence]s matching the given query parameters.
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
  Future<List<KnowledgeGapEvidence>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<KnowledgeGapEvidence>(
      where: where?.call(KnowledgeGapEvidence.t),
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [KnowledgeGapEvidence]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `KnowledgeGapEvidence.t`.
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
  _ida.Stream<List<KnowledgeGapEvidence>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    KnowledgeGapEvidenceInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<KnowledgeGapEvidence>(
      where: where?.call(KnowledgeGapEvidence.t),
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [KnowledgeGapEvidence] matching the given query parameters.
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
  Future<KnowledgeGapEvidence?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    KnowledgeGapEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<KnowledgeGapEvidence>(
      where: where?.call(KnowledgeGapEvidence.t),
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [KnowledgeGapEvidence] by its [id] or null if no such row exists.
  Future<KnowledgeGapEvidence?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    KnowledgeGapEvidenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<KnowledgeGapEvidence>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [KnowledgeGapEvidence]s in the list and returns the inserted rows.
  ///
  /// The returned [KnowledgeGapEvidence]s will have their `id` fields set.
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
  Future<List<KnowledgeGapEvidence>> insert(
    _is.DatabaseSession session,
    List<KnowledgeGapEvidence> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<KnowledgeGapEvidence>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [KnowledgeGapEvidence] and returns the inserted row.
  ///
  /// The returned [KnowledgeGapEvidence] will have its `id` field set.
  Future<KnowledgeGapEvidence> insertRow(
    _is.DatabaseSession session,
    KnowledgeGapEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<KnowledgeGapEvidence>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [KnowledgeGapEvidence]s in the list and returns the resulting rows.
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
  /// The returned [KnowledgeGapEvidence]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapEvidence>> upsert(
    _is.DatabaseSession session,
    List<KnowledgeGapEvidence> rows, {
    required _is.ColumnSelections<KnowledgeGapEvidenceTable> conflictColumns,
    _is.ColumnSelections<KnowledgeGapEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<KnowledgeGapEvidence>(
      rows,
      conflictColumns: conflictColumns(KnowledgeGapEvidence.t),
      updateColumns: updateColumns?.call(KnowledgeGapEvidence.t),
      updateWhere: updateWhere?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [KnowledgeGapEvidence] and returns the resulting row.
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
  /// The returned [KnowledgeGapEvidence] will have its `id` field set.
  Future<KnowledgeGapEvidence?> upsertRow(
    _is.DatabaseSession session,
    KnowledgeGapEvidence row, {
    required _is.ColumnSelections<KnowledgeGapEvidenceTable> conflictColumns,
    _is.ColumnSelections<KnowledgeGapEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<KnowledgeGapEvidence>(
      row,
      conflictColumns: conflictColumns(KnowledgeGapEvidence.t),
      updateColumns: updateColumns?.call(KnowledgeGapEvidence.t),
      updateWhere: updateWhere?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGapEvidence]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapEvidence>> update(
    _is.DatabaseSession session,
    List<KnowledgeGapEvidence> rows, {
    _is.ColumnSelections<KnowledgeGapEvidenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<KnowledgeGapEvidence>(
      rows,
      columns: columns?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [KnowledgeGapEvidence]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KnowledgeGapEvidence> updateRow(
    _is.DatabaseSession session,
    KnowledgeGapEvidence row, {
    _is.ColumnSelections<KnowledgeGapEvidenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<KnowledgeGapEvidence>(
      row,
      columns: columns?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KnowledgeGapEvidence] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<KnowledgeGapEvidence?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<KnowledgeGapEvidenceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<KnowledgeGapEvidence>(
      id,
      columnValues: columnValues(KnowledgeGapEvidence.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [KnowledgeGapEvidence]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<KnowledgeGapEvidence>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<KnowledgeGapEvidenceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<KnowledgeGapEvidence>(
      columnValues: columnValues(KnowledgeGapEvidence.t.updateTable),
      where: where(KnowledgeGapEvidence.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [KnowledgeGapEvidence]s in the list and returns the deleted rows.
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
  Future<List<KnowledgeGapEvidence>> delete(
    _is.DatabaseSession session,
    List<KnowledgeGapEvidence> rows, {
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<KnowledgeGapEvidence>(
      rows,
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [KnowledgeGapEvidence].
  Future<KnowledgeGapEvidence> deleteRow(
    _is.DatabaseSession session,
    KnowledgeGapEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KnowledgeGapEvidence>(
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
  Future<List<KnowledgeGapEvidence>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable> where,
    _is.OrderByBuilder<KnowledgeGapEvidenceTable>? orderBy,
    _is.OrderByListBuilder<KnowledgeGapEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<KnowledgeGapEvidence>(
      where: where(KnowledgeGapEvidence.t),
      orderBy: orderBy?.call(KnowledgeGapEvidence.t),
      orderByList: orderByList?.call(KnowledgeGapEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<KnowledgeGapEvidence>(
      where: where?.call(KnowledgeGapEvidence.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [KnowledgeGapEvidence] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<KnowledgeGapEvidenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<KnowledgeGapEvidence>(
      where: where(KnowledgeGapEvidence.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class KnowledgeGapEvidenceAttachRowRepository {
  const KnowledgeGapEvidenceAttachRowRepository._();

  /// Creates a relation between the given [KnowledgeGapEvidence] and [KnowledgeGap]
  /// by setting the [KnowledgeGapEvidence]'s foreign key `knowledgeGapId` to refer to the [KnowledgeGap].
  Future<void> knowledgeGap(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence,
    _iaxj0p9i.KnowledgeGap knowledgeGap, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      knowledgeGapId: knowledgeGap.id,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.knowledgeGapId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapEvidence] and [MasterySnapshot]
  /// by setting the [KnowledgeGapEvidence]'s foreign key `masterySnapshotId` to refer to the [MasterySnapshot].
  Future<void> masterySnapshot(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence,
    _ithwqw8e.MasterySnapshot masterySnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }
    if (masterySnapshot.id == null) {
      throw ArgumentError.notNull('masterySnapshot.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      masterySnapshotId: masterySnapshot.id,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.masterySnapshotId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapEvidence] and [AssessmentAttempt]
  /// by setting the [KnowledgeGapEvidence]'s foreign key `relatedAttemptId` to refer to the [AssessmentAttempt].
  Future<void> relatedAttempt(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence,
    _i51i7e4f.AssessmentAttempt relatedAttempt, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }
    if (relatedAttempt.id == null) {
      throw ArgumentError.notNull('relatedAttempt.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      relatedAttemptId: relatedAttempt.id,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.relatedAttemptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [KnowledgeGapEvidence] and [Concept]
  /// by setting the [KnowledgeGapEvidence]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      conceptId: concept.id,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.conceptId],
      transaction: transaction,
    );
  }
}

class KnowledgeGapEvidenceDetachRowRepository {
  const KnowledgeGapEvidenceDetachRowRepository._();

  /// Detaches the relation between this [KnowledgeGapEvidence] and the [MasterySnapshot] set in `masterySnapshot`
  /// by setting the [KnowledgeGapEvidence]'s foreign key `masterySnapshotId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> masterySnapshot(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      masterySnapshotId: null,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.masterySnapshotId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [KnowledgeGapEvidence] and the [AssessmentAttempt] set in `relatedAttempt`
  /// by setting the [KnowledgeGapEvidence]'s foreign key `relatedAttemptId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedAttempt(
    _is.DatabaseSession session,
    KnowledgeGapEvidence knowledgeGapEvidence, {
    _is.Transaction? transaction,
  }) async {
    if (knowledgeGapEvidence.id == null) {
      throw ArgumentError.notNull('knowledgeGapEvidence.id');
    }

    var $knowledgeGapEvidence = knowledgeGapEvidence.copyWith(
      relatedAttemptId: null,
    );
    await session.db.updateRow<KnowledgeGapEvidence>(
      $knowledgeGapEvidence,
      columns: [KnowledgeGapEvidence.t.relatedAttemptId],
      transaction: transaction,
    );
  }
}
