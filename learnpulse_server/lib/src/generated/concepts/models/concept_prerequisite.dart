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
import '../../courses/models/course.dart' as _ihz1wd4b;

/// Server-only directed prerequisite edge in a course's concept DAG.
///
/// `prerequisiteConceptId` must be learned before `conceptId`.
abstract class ConceptPrerequisite
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ConceptPrerequisite._({
    this.id,
    required this.courseId,
    this.course,
    required this.conceptId,
    this.concept,
    required this.prerequisiteConceptId,
    this.prerequisiteConcept,
    this.rationale,
    bool? createdByAi,
    DateTime? createdAt,
  }) : createdByAi = createdByAi ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ConceptPrerequisite({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _is.UuidValue prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept,
    String? rationale,
    bool? createdByAi,
    DateTime? createdAt,
  }) = _ConceptPrerequisiteImpl;

  factory ConceptPrerequisite.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConceptPrerequisite(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      prerequisiteConceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['prerequisiteConceptId'],
      ),
      prerequisiteConcept: jsonSerialization['prerequisiteConcept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['prerequisiteConcept'],
            ),
      rationale: jsonSerialization['rationale'] as String?,
      createdByAi: jsonSerialization['createdByAi'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['createdByAi']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ConceptPrerequisiteTable();

  static const db = ConceptPrerequisiteRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _is.UuidValue prerequisiteConceptId;

  _iirfap5y.Concept? prerequisiteConcept;

  String? rationale;

  bool createdByAi;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ConceptPrerequisite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConceptPrerequisite copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedConceptPrerequisite$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedConceptPrerequisite$concept(),
    _is.UuidValue? prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept =
        const _UndefinedConceptPrerequisite$concept(),
    String? rationale,
    bool? createdByAi,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptPrerequisite',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'prerequisiteConceptId': prerequisiteConceptId.toJson(),
      if (prerequisiteConcept != null)
        'prerequisiteConcept': prerequisiteConcept?.toJson(),
      if (rationale != null) 'rationale': rationale,
      'createdByAi': createdByAi,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ConceptPrerequisiteInclude include({
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _iirfap5y.ConceptInclude? prerequisiteConcept,
  }) {
    return ConceptPrerequisiteInclude._(
      course: course,
      concept: concept,
      prerequisiteConcept: prerequisiteConcept,
    );
  }

  static ConceptPrerequisiteIncludeList includeList({
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    ConceptPrerequisiteInclude? include,
  }) {
    return ConceptPrerequisiteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedConceptPrerequisite$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedConceptPrerequisite$course();
}

class _UndefinedConceptPrerequisite$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedConceptPrerequisite$concept();
}

class _ConceptPrerequisiteImpl extends ConceptPrerequisite {
  _ConceptPrerequisiteImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _is.UuidValue prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept,
    String? rationale,
    bool? createdByAi,
    DateTime? createdAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         conceptId: conceptId,
         concept: concept,
         prerequisiteConceptId: prerequisiteConceptId,
         prerequisiteConcept: prerequisiteConcept,
         rationale: rationale,
         createdByAi: createdByAi,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConceptPrerequisite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConceptPrerequisite copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedConceptPrerequisite$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedConceptPrerequisite$concept(),
    _is.UuidValue? prerequisiteConceptId,
    _iirfap5y.Concept? prerequisiteConcept =
        const _UndefinedConceptPrerequisite$concept(),
    Object? rationale = _Undefined,
    bool? createdByAi,
    DateTime? createdAt,
  }) {
    return ConceptPrerequisite(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      prerequisiteConceptId:
          prerequisiteConceptId ?? this.prerequisiteConceptId,
      prerequisiteConcept: prerequisiteConcept is _is.UndefinedSentinel
          ? this.prerequisiteConcept?.copyWith()
          : prerequisiteConcept,
      rationale: rationale is String? ? rationale : this.rationale,
      createdByAi: createdByAi ?? this.createdByAi,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ConceptPrerequisiteUpdateTable
    extends _is.UpdateTable<ConceptPrerequisiteTable> {
  ConceptPrerequisiteUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> prerequisiteConceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.prerequisiteConceptId,
    value,
  );

  _is.ColumnValue<String, String> rationale(String? value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<bool, bool> createdByAi(bool value) => _is.ColumnValue(
    table.createdByAi,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ConceptPrerequisiteTable extends _is.Table<_is.UuidValue?> {
  ConceptPrerequisiteTable({super.tableRelation})
    : super(tableName: 'concept_prerequisite') {
    updateTable = ConceptPrerequisiteUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    prerequisiteConceptId = _is.ColumnUuid(
      'prerequisiteConceptId',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    createdByAi = _is.ColumnBool(
      'createdByAi',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ConceptPrerequisiteUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnUuid prerequisiteConceptId;

  _iirfap5y.ConceptTable? _prerequisiteConcept;

  late final _is.ColumnString rationale;

  late final _is.ColumnBool createdByAi;

  late final _is.ColumnDateTime createdAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: ConceptPrerequisite.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: ConceptPrerequisite.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _iirfap5y.ConceptTable get prerequisiteConcept {
    if (_prerequisiteConcept != null) return _prerequisiteConcept!;
    _prerequisiteConcept = _is.createRelationTable(
      relationFieldName: 'prerequisiteConcept',
      field: ConceptPrerequisite.t.prerequisiteConceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _prerequisiteConcept!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    conceptId,
    prerequisiteConceptId,
    rationale,
    createdByAi,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'concept') {
      return concept;
    }
    if (relationField == 'prerequisiteConcept') {
      return prerequisiteConcept;
    }
    return null;
  }
}

class ConceptPrerequisiteInclude extends _is.IncludeObject {
  ConceptPrerequisiteInclude._({
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _iirfap5y.ConceptInclude? prerequisiteConcept,
  }) {
    _course = course;
    _concept = concept;
    _prerequisiteConcept = prerequisiteConcept;
  }

  _ihz1wd4b.CourseInclude? _course;

  _iirfap5y.ConceptInclude? _concept;

  _iirfap5y.ConceptInclude? _prerequisiteConcept;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'concept': _concept,
    'prerequisiteConcept': _prerequisiteConcept,
  };

  @override
  _is.Table<_is.UuidValue?> get table => ConceptPrerequisite.t;
}

class ConceptPrerequisiteIncludeList extends _is.IncludeList {
  ConceptPrerequisiteIncludeList._({
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConceptPrerequisite.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ConceptPrerequisite.t;
}

class ConceptPrerequisiteRepository {
  const ConceptPrerequisiteRepository._();

  final attachRow = const ConceptPrerequisiteAttachRowRepository._();

  /// Returns a list of [ConceptPrerequisite]s matching the given query parameters.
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
  Future<List<ConceptPrerequisite>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    _is.Transaction? transaction,
    ConceptPrerequisiteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConceptPrerequisite>(
      where: where?.call(ConceptPrerequisite.t),
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConceptPrerequisite]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConceptPrerequisite.t`.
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
  _ida.Stream<List<ConceptPrerequisite>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    ConceptPrerequisiteInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConceptPrerequisite>(
      where: where?.call(ConceptPrerequisite.t),
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConceptPrerequisite] matching the given query parameters.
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
  Future<ConceptPrerequisite?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    int? offset,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    _is.Transaction? transaction,
    ConceptPrerequisiteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConceptPrerequisite>(
      where: where?.call(ConceptPrerequisite.t),
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConceptPrerequisite] by its [id] or null if no such row exists.
  Future<ConceptPrerequisite?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ConceptPrerequisiteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConceptPrerequisite>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConceptPrerequisite]s in the list and returns the inserted rows.
  ///
  /// The returned [ConceptPrerequisite]s will have their `id` fields set.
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
  Future<List<ConceptPrerequisite>> insert(
    _is.DatabaseSession session,
    List<ConceptPrerequisite> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConceptPrerequisite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConceptPrerequisite] and returns the inserted row.
  ///
  /// The returned [ConceptPrerequisite] will have its `id` field set.
  Future<ConceptPrerequisite> insertRow(
    _is.DatabaseSession session,
    ConceptPrerequisite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConceptPrerequisite>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConceptPrerequisite]s in the list and returns the resulting rows.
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
  /// The returned [ConceptPrerequisite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptPrerequisite>> upsert(
    _is.DatabaseSession session,
    List<ConceptPrerequisite> rows, {
    required _is.ColumnSelections<ConceptPrerequisiteTable> conflictColumns,
    _is.ColumnSelections<ConceptPrerequisiteTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConceptPrerequisite>(
      rows,
      conflictColumns: conflictColumns(ConceptPrerequisite.t),
      updateColumns: updateColumns?.call(ConceptPrerequisite.t),
      updateWhere: updateWhere?.call(ConceptPrerequisite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConceptPrerequisite] and returns the resulting row.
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
  /// The returned [ConceptPrerequisite] will have its `id` field set.
  Future<ConceptPrerequisite?> upsertRow(
    _is.DatabaseSession session,
    ConceptPrerequisite row, {
    required _is.ColumnSelections<ConceptPrerequisiteTable> conflictColumns,
    _is.ColumnSelections<ConceptPrerequisiteTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConceptPrerequisite>(
      row,
      conflictColumns: conflictColumns(ConceptPrerequisite.t),
      updateColumns: updateColumns?.call(ConceptPrerequisite.t),
      updateWhere: updateWhere?.call(ConceptPrerequisite.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConceptPrerequisite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptPrerequisite>> update(
    _is.DatabaseSession session,
    List<ConceptPrerequisite> rows, {
    _is.ColumnSelections<ConceptPrerequisiteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConceptPrerequisite>(
      rows,
      columns: columns?.call(ConceptPrerequisite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConceptPrerequisite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConceptPrerequisite> updateRow(
    _is.DatabaseSession session,
    ConceptPrerequisite row, {
    _is.ColumnSelections<ConceptPrerequisiteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConceptPrerequisite>(
      row,
      columns: columns?.call(ConceptPrerequisite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConceptPrerequisite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConceptPrerequisite?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ConceptPrerequisiteUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConceptPrerequisite>(
      id,
      columnValues: columnValues(ConceptPrerequisite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConceptPrerequisite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptPrerequisite>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConceptPrerequisiteUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ConceptPrerequisiteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConceptPrerequisite>(
      columnValues: columnValues(ConceptPrerequisite.t.updateTable),
      where: where(ConceptPrerequisite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConceptPrerequisite]s in the list and returns the deleted rows.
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
  Future<List<ConceptPrerequisite>> delete(
    _is.DatabaseSession session,
    List<ConceptPrerequisite> rows, {
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConceptPrerequisite>(
      rows,
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConceptPrerequisite].
  Future<ConceptPrerequisite> deleteRow(
    _is.DatabaseSession session,
    ConceptPrerequisite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConceptPrerequisite>(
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
  Future<List<ConceptPrerequisite>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptPrerequisiteTable> where,
    _is.OrderByBuilder<ConceptPrerequisiteTable>? orderBy,
    _is.OrderByListBuilder<ConceptPrerequisiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConceptPrerequisite>(
      where: where(ConceptPrerequisite.t),
      orderBy: orderBy?.call(ConceptPrerequisite.t),
      orderByList: orderByList?.call(ConceptPrerequisite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptPrerequisiteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConceptPrerequisite>(
      where: where?.call(ConceptPrerequisite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConceptPrerequisite] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptPrerequisiteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConceptPrerequisite>(
      where: where(ConceptPrerequisite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ConceptPrerequisiteAttachRowRepository {
  const ConceptPrerequisiteAttachRowRepository._();

  /// Creates a relation between the given [ConceptPrerequisite] and [Course]
  /// by setting the [ConceptPrerequisite]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    ConceptPrerequisite conceptPrerequisite,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (conceptPrerequisite.id == null) {
      throw ArgumentError.notNull('conceptPrerequisite.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $conceptPrerequisite = conceptPrerequisite.copyWith(
      courseId: course.id,
    );
    await session.db.updateRow<ConceptPrerequisite>(
      $conceptPrerequisite,
      columns: [ConceptPrerequisite.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ConceptPrerequisite] and [Concept]
  /// by setting the [ConceptPrerequisite]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    ConceptPrerequisite conceptPrerequisite,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (conceptPrerequisite.id == null) {
      throw ArgumentError.notNull('conceptPrerequisite.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $conceptPrerequisite = conceptPrerequisite.copyWith(
      conceptId: concept.id,
    );
    await session.db.updateRow<ConceptPrerequisite>(
      $conceptPrerequisite,
      columns: [ConceptPrerequisite.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ConceptPrerequisite] and [Concept]
  /// by setting the [ConceptPrerequisite]'s foreign key `prerequisiteConceptId` to refer to the [Concept].
  Future<void> prerequisiteConcept(
    _is.DatabaseSession session,
    ConceptPrerequisite conceptPrerequisite,
    _iirfap5y.Concept prerequisiteConcept, {
    _is.Transaction? transaction,
  }) async {
    if (conceptPrerequisite.id == null) {
      throw ArgumentError.notNull('conceptPrerequisite.id');
    }
    if (prerequisiteConcept.id == null) {
      throw ArgumentError.notNull('prerequisiteConcept.id');
    }

    var $conceptPrerequisite = conceptPrerequisite.copyWith(
      prerequisiteConceptId: prerequisiteConcept.id,
    );
    await session.db.updateRow<ConceptPrerequisite>(
      $conceptPrerequisite,
      columns: [ConceptPrerequisite.t.prerequisiteConceptId],
      transaction: transaction,
    );
  }
}
