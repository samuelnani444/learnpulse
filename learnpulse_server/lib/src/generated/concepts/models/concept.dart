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
import '../../concepts/models/concept_status.dart' as _itx33t6b;
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../documents/models/course_document.dart' as _i9xh86za;

/// Server-only learning concept belonging to a course.
abstract class Concept
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Concept._({
    this.id,
    required this.courseId,
    this.course,
    this.sourceDocumentId,
    this.sourceDocument,
    required this.normalizedName,
    required this.slug,
    required this.description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    bool? createdByAi,
    this.modelName,
    this.promptVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : difficulty = difficulty ?? _iff3k3kv.DifficultyLevel.medium,
       status = status ?? _itx33t6b.ConceptStatus.draft,
       createdByAi = createdByAi ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Concept({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? sourceDocumentId,
    _i9xh86za.CourseDocument? sourceDocument,
    required String normalizedName,
    required String slug,
    required String description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ConceptImpl;

  factory Concept.fromJson(Map<String, dynamic> jsonSerialization) {
    return Concept(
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
      sourceDocumentId: jsonSerialization['sourceDocumentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['sourceDocumentId'],
            ),
      sourceDocument: jsonSerialization['sourceDocument'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['sourceDocument'],
            ),
      normalizedName: jsonSerialization['normalizedName'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String,
      difficulty: jsonSerialization['difficulty'] == null
          ? null
          : _iff3k3kv.DifficultyLevel.fromJson(
              (jsonSerialization['difficulty'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _itx33t6b.ConceptStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdByAi: jsonSerialization['createdByAi'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['createdByAi']),
      modelName: jsonSerialization['modelName'] as String?,
      promptVersion: jsonSerialization['promptVersion'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ConceptTable();

  static const db = ConceptRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? sourceDocumentId;

  _i9xh86za.CourseDocument? sourceDocument;

  String normalizedName;

  String slug;

  String description;

  _iff3k3kv.DifficultyLevel difficulty;

  _itx33t6b.ConceptStatus status;

  bool createdByAi;

  String? modelName;

  String? promptVersion;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Concept]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Concept copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedConcept$course(),
    _is.UuidValue? sourceDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? sourceDocument =
        const _UndefinedConcept$sourceDocument(),
    String? normalizedName,
    String? slug,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Concept',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (sourceDocumentId != null)
        'sourceDocumentId': sourceDocumentId?.toJson(),
      if (sourceDocument != null) 'sourceDocument': sourceDocument?.toJson(),
      'normalizedName': normalizedName,
      'slug': slug,
      'description': description,
      'difficulty': difficulty.toJson(),
      'status': status.toJson(),
      'createdByAi': createdByAi,
      if (modelName != null) 'modelName': modelName,
      if (promptVersion != null) 'promptVersion': promptVersion,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ConceptInclude include({
    _ihz1wd4b.CourseInclude? course,
    _i9xh86za.CourseDocumentInclude? sourceDocument,
  }) {
    return ConceptInclude._(
      course: course,
      sourceDocument: sourceDocument,
    );
  }

  static ConceptIncludeList includeList({
    _is.WhereExpressionBuilder<ConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    ConceptInclude? include,
  }) {
    return ConceptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedConcept$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedConcept$course();
}

class _UndefinedConcept$sourceDocument extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedConcept$sourceDocument();
}

class _ConceptImpl extends Concept {
  _ConceptImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? sourceDocumentId,
    _i9xh86za.CourseDocument? sourceDocument,
    required String normalizedName,
    required String slug,
    required String description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         sourceDocumentId: sourceDocumentId,
         sourceDocument: sourceDocument,
         normalizedName: normalizedName,
         slug: slug,
         description: description,
         difficulty: difficulty,
         status: status,
         createdByAi: createdByAi,
         modelName: modelName,
         promptVersion: promptVersion,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Concept]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Concept copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedConcept$course(),
    _is.UuidValue? sourceDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? sourceDocument =
        const _UndefinedConcept$sourceDocument(),
    String? normalizedName,
    String? slug,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    bool? createdByAi,
    Object? modelName = _Undefined,
    Object? promptVersion = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Concept(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      sourceDocumentId: sourceDocumentId is _is.UndefinedSentinel
          ? this.sourceDocumentId
          : sourceDocumentId,
      sourceDocument: sourceDocument is _is.UndefinedSentinel
          ? this.sourceDocument?.copyWith()
          : sourceDocument,
      normalizedName: normalizedName ?? this.normalizedName,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      status: status ?? this.status,
      createdByAi: createdByAi ?? this.createdByAi,
      modelName: modelName is String? ? modelName : this.modelName,
      promptVersion: promptVersion is String?
          ? promptVersion
          : this.promptVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ConceptUpdateTable extends _is.UpdateTable<ConceptTable> {
  ConceptUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> sourceDocumentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.sourceDocumentId,
    value,
  );

  _is.ColumnValue<String, String> normalizedName(String value) =>
      _is.ColumnValue(
        table.normalizedName,
        value,
      );

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_iff3k3kv.DifficultyLevel, _iff3k3kv.DifficultyLevel>
  difficulty(_iff3k3kv.DifficultyLevel value) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<_itx33t6b.ConceptStatus, _itx33t6b.ConceptStatus> status(
    _itx33t6b.ConceptStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> createdByAi(bool value) => _is.ColumnValue(
    table.createdByAi,
    value,
  );

  _is.ColumnValue<String, String> modelName(String? value) => _is.ColumnValue(
    table.modelName,
    value,
  );

  _is.ColumnValue<String, String> promptVersion(String? value) =>
      _is.ColumnValue(
        table.promptVersion,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ConceptTable extends _is.Table<_is.UuidValue?> {
  ConceptTable({super.tableRelation}) : super(tableName: 'concept') {
    updateTable = ConceptUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    sourceDocumentId = _is.ColumnUuid(
      'sourceDocumentId',
      this,
    );
    normalizedName = _is.ColumnString(
      'normalizedName',
      this,
    );
    slug = _is.ColumnString(
      'slug',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    difficulty = _is.ColumnEnum(
      'difficulty',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdByAi = _is.ColumnBool(
      'createdByAi',
      this,
      hasDefault: true,
    );
    modelName = _is.ColumnString(
      'modelName',
      this,
    );
    promptVersion = _is.ColumnString(
      'promptVersion',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ConceptUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid sourceDocumentId;

  _i9xh86za.CourseDocumentTable? _sourceDocument;

  late final _is.ColumnString normalizedName;

  late final _is.ColumnString slug;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_iff3k3kv.DifficultyLevel> difficulty;

  late final _is.ColumnEnum<_itx33t6b.ConceptStatus> status;

  late final _is.ColumnBool createdByAi;

  late final _is.ColumnString modelName;

  late final _is.ColumnString promptVersion;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: Concept.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _i9xh86za.CourseDocumentTable get sourceDocument {
    if (_sourceDocument != null) return _sourceDocument!;
    _sourceDocument = _is.createRelationTable(
      relationFieldName: 'sourceDocument',
      field: Concept.t.sourceDocumentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _sourceDocument!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    sourceDocumentId,
    normalizedName,
    slug,
    description,
    difficulty,
    status,
    createdByAi,
    modelName,
    promptVersion,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'sourceDocument') {
      return sourceDocument;
    }
    return null;
  }
}

class ConceptInclude extends _is.IncludeObject {
  ConceptInclude._({
    _ihz1wd4b.CourseInclude? course,
    _i9xh86za.CourseDocumentInclude? sourceDocument,
  }) {
    _course = course;
    _sourceDocument = sourceDocument;
  }

  _ihz1wd4b.CourseInclude? _course;

  _i9xh86za.CourseDocumentInclude? _sourceDocument;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'sourceDocument': _sourceDocument,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Concept.t;
}

class ConceptIncludeList extends _is.IncludeList {
  ConceptIncludeList._({
    _is.WhereExpressionBuilder<ConceptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Concept.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Concept.t;
}

class ConceptRepository {
  const ConceptRepository._();

  final attachRow = const ConceptAttachRowRepository._();

  final detachRow = const ConceptDetachRowRepository._();

  /// Returns a list of [Concept]s matching the given query parameters.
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
  Future<List<Concept>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    _is.Transaction? transaction,
    ConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Concept>(
      where: where?.call(Concept.t),
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Concept]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Concept.t`.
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
  _ida.Stream<List<Concept>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    ConceptInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Concept>(
      where: where?.call(Concept.t),
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Concept] matching the given query parameters.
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
  Future<Concept?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptTable>? where,
    int? offset,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    _is.Transaction? transaction,
    ConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Concept>(
      where: where?.call(Concept.t),
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Concept] by its [id] or null if no such row exists.
  Future<Concept?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Concept>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Concept]s in the list and returns the inserted rows.
  ///
  /// The returned [Concept]s will have their `id` fields set.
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
  Future<List<Concept>> insert(
    _is.DatabaseSession session,
    List<Concept> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Concept>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Concept] and returns the inserted row.
  ///
  /// The returned [Concept] will have its `id` field set.
  Future<Concept> insertRow(
    _is.DatabaseSession session,
    Concept row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Concept>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Concept]s in the list and returns the resulting rows.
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
  /// The returned [Concept]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Concept>> upsert(
    _is.DatabaseSession session,
    List<Concept> rows, {
    required _is.ColumnSelections<ConceptTable> conflictColumns,
    _is.ColumnSelections<ConceptTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Concept>(
      rows,
      conflictColumns: conflictColumns(Concept.t),
      updateColumns: updateColumns?.call(Concept.t),
      updateWhere: updateWhere?.call(Concept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Concept] and returns the resulting row.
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
  /// The returned [Concept] will have its `id` field set.
  Future<Concept?> upsertRow(
    _is.DatabaseSession session,
    Concept row, {
    required _is.ColumnSelections<ConceptTable> conflictColumns,
    _is.ColumnSelections<ConceptTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Concept>(
      row,
      conflictColumns: conflictColumns(Concept.t),
      updateColumns: updateColumns?.call(Concept.t),
      updateWhere: updateWhere?.call(Concept.t),
      transaction: transaction,
    );
  }

  /// Updates all [Concept]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Concept>> update(
    _is.DatabaseSession session,
    List<Concept> rows, {
    _is.ColumnSelections<ConceptTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Concept>(
      rows,
      columns: columns?.call(Concept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Concept]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Concept> updateRow(
    _is.DatabaseSession session,
    Concept row, {
    _is.ColumnSelections<ConceptTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Concept>(
      row,
      columns: columns?.call(Concept.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Concept] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Concept?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ConceptUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Concept>(
      id,
      columnValues: columnValues(Concept.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Concept]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Concept>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConceptUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ConceptTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Concept>(
      columnValues: columnValues(Concept.t.updateTable),
      where: where(Concept.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Concept]s in the list and returns the deleted rows.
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
  Future<List<Concept>> delete(
    _is.DatabaseSession session,
    List<Concept> rows, {
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Concept>(
      rows,
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Concept].
  Future<Concept> deleteRow(
    _is.DatabaseSession session,
    Concept row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Concept>(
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
  Future<List<Concept>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptTable> where,
    _is.OrderByBuilder<ConceptTable>? orderBy,
    _is.OrderByListBuilder<ConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Concept>(
      where: where(Concept.t),
      orderBy: orderBy?.call(Concept.t),
      orderByList: orderByList?.call(Concept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Concept>(
      where: where?.call(Concept.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Concept] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Concept>(
      where: where(Concept.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ConceptAttachRowRepository {
  const ConceptAttachRowRepository._();

  /// Creates a relation between the given [Concept] and [Course]
  /// by setting the [Concept]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    Concept concept,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $concept = concept.copyWith(courseId: course.id);
    await session.db.updateRow<Concept>(
      $concept,
      columns: [Concept.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Concept] and [CourseDocument]
  /// by setting the [Concept]'s foreign key `sourceDocumentId` to refer to the [CourseDocument].
  Future<void> sourceDocument(
    _is.DatabaseSession session,
    Concept concept,
    _i9xh86za.CourseDocument sourceDocument, {
    _is.Transaction? transaction,
  }) async {
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }
    if (sourceDocument.id == null) {
      throw ArgumentError.notNull('sourceDocument.id');
    }

    var $concept = concept.copyWith(sourceDocumentId: sourceDocument.id);
    await session.db.updateRow<Concept>(
      $concept,
      columns: [Concept.t.sourceDocumentId],
      transaction: transaction,
    );
  }
}

class ConceptDetachRowRepository {
  const ConceptDetachRowRepository._();

  /// Detaches the relation between this [Concept] and the [CourseDocument] set in `sourceDocument`
  /// by setting the [Concept]'s foreign key `sourceDocumentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> sourceDocument(
    _is.DatabaseSession session,
    Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $concept = concept.copyWith(sourceDocumentId: null);
    await session.db.updateRow<Concept>(
      $concept,
      columns: [Concept.t.sourceDocumentId],
      transaction: transaction,
    );
  }
}
