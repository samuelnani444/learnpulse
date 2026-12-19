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
import '../../documents/models/course_document.dart' as _i9xh86za;
import '../../documents/models/document_chunk.dart' as _iomkjcbc;

/// Server-only grounding link between a [Concept] and a persisted [DocumentChunk].
abstract class ConceptSourceReference
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ConceptSourceReference._({
    this.id,
    required this.conceptId,
    this.concept,
    required this.documentId,
    this.document,
    required this.chunkId,
    this.chunk,
    required this.pageNumber,
    this.excerpt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ConceptSourceReference({
    _is.UuidValue? id,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _is.UuidValue documentId,
    _i9xh86za.CourseDocument? document,
    required _is.UuidValue chunkId,
    _iomkjcbc.DocumentChunk? chunk,
    required int pageNumber,
    String? excerpt,
    DateTime? createdAt,
  }) = _ConceptSourceReferenceImpl;

  factory ConceptSourceReference.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConceptSourceReference(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      documentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['documentId'],
      ),
      document: jsonSerialization['document'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['document'],
            ),
      chunkId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['chunkId'],
      ),
      chunk: jsonSerialization['chunk'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iomkjcbc.DocumentChunk>(
              jsonSerialization['chunk'],
            ),
      pageNumber: jsonSerialization['pageNumber'] as int,
      excerpt: jsonSerialization['excerpt'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ConceptSourceReferenceTable();

  static const db = ConceptSourceReferenceRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _is.UuidValue documentId;

  _i9xh86za.CourseDocument? document;

  _is.UuidValue chunkId;

  _iomkjcbc.DocumentChunk? chunk;

  int pageNumber;

  String? excerpt;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ConceptSourceReference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConceptSourceReference copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept =
        const _UndefinedConceptSourceReference$concept(),
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document =
        const _UndefinedConceptSourceReference$document(),
    _is.UuidValue? chunkId,
    _iomkjcbc.DocumentChunk? chunk =
        const _UndefinedConceptSourceReference$chunk(),
    int? pageNumber,
    String? excerpt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptSourceReference',
      if (id != null) 'id': id?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'documentId': documentId.toJson(),
      if (document != null) 'document': document?.toJson(),
      'chunkId': chunkId.toJson(),
      if (chunk != null) 'chunk': chunk?.toJson(),
      'pageNumber': pageNumber,
      if (excerpt != null) 'excerpt': excerpt,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ConceptSourceReferenceInclude include({
    _iirfap5y.ConceptInclude? concept,
    _i9xh86za.CourseDocumentInclude? document,
    _iomkjcbc.DocumentChunkInclude? chunk,
  }) {
    return ConceptSourceReferenceInclude._(
      concept: concept,
      document: document,
      chunk: chunk,
    );
  }

  static ConceptSourceReferenceIncludeList includeList({
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    ConceptSourceReferenceInclude? include,
  }) {
    return ConceptSourceReferenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedConceptSourceReference$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedConceptSourceReference$concept();
}

class _UndefinedConceptSourceReference$document extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedConceptSourceReference$document();
}

class _UndefinedConceptSourceReference$chunk extends _is.UndefinedSentinel
    implements _iomkjcbc.DocumentChunk {
  const _UndefinedConceptSourceReference$chunk();
}

class _ConceptSourceReferenceImpl extends ConceptSourceReference {
  _ConceptSourceReferenceImpl({
    _is.UuidValue? id,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _is.UuidValue documentId,
    _i9xh86za.CourseDocument? document,
    required _is.UuidValue chunkId,
    _iomkjcbc.DocumentChunk? chunk,
    required int pageNumber,
    String? excerpt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         conceptId: conceptId,
         concept: concept,
         documentId: documentId,
         document: document,
         chunkId: chunkId,
         chunk: chunk,
         pageNumber: pageNumber,
         excerpt: excerpt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ConceptSourceReference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConceptSourceReference copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept =
        const _UndefinedConceptSourceReference$concept(),
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document =
        const _UndefinedConceptSourceReference$document(),
    _is.UuidValue? chunkId,
    _iomkjcbc.DocumentChunk? chunk =
        const _UndefinedConceptSourceReference$chunk(),
    int? pageNumber,
    Object? excerpt = _Undefined,
    DateTime? createdAt,
  }) {
    return ConceptSourceReference(
      id: id is _is.UndefinedSentinel ? this.id : id,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      documentId: documentId ?? this.documentId,
      document: document is _is.UndefinedSentinel
          ? this.document?.copyWith()
          : document,
      chunkId: chunkId ?? this.chunkId,
      chunk: chunk is _is.UndefinedSentinel ? this.chunk?.copyWith() : chunk,
      pageNumber: pageNumber ?? this.pageNumber,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ConceptSourceReferenceUpdateTable
    extends _is.UpdateTable<ConceptSourceReferenceTable> {
  ConceptSourceReferenceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> documentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.documentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> chunkId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.chunkId,
        value,
      );

  _is.ColumnValue<int, int> pageNumber(int value) => _is.ColumnValue(
    table.pageNumber,
    value,
  );

  _is.ColumnValue<String, String> excerpt(String? value) => _is.ColumnValue(
    table.excerpt,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ConceptSourceReferenceTable extends _is.Table<_is.UuidValue?> {
  ConceptSourceReferenceTable({super.tableRelation})
    : super(tableName: 'concept_source_reference') {
    updateTable = ConceptSourceReferenceUpdateTable(this);
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    documentId = _is.ColumnUuid(
      'documentId',
      this,
    );
    chunkId = _is.ColumnUuid(
      'chunkId',
      this,
    );
    pageNumber = _is.ColumnInt(
      'pageNumber',
      this,
    );
    excerpt = _is.ColumnString(
      'excerpt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ConceptSourceReferenceUpdateTable updateTable;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnUuid documentId;

  _i9xh86za.CourseDocumentTable? _document;

  late final _is.ColumnUuid chunkId;

  _iomkjcbc.DocumentChunkTable? _chunk;

  late final _is.ColumnInt pageNumber;

  late final _is.ColumnString excerpt;

  late final _is.ColumnDateTime createdAt;

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: ConceptSourceReference.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _i9xh86za.CourseDocumentTable get document {
    if (_document != null) return _document!;
    _document = _is.createRelationTable(
      relationFieldName: 'document',
      field: ConceptSourceReference.t.documentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _document!;
  }

  _iomkjcbc.DocumentChunkTable get chunk {
    if (_chunk != null) return _chunk!;
    _chunk = _is.createRelationTable(
      relationFieldName: 'chunk',
      field: ConceptSourceReference.t.chunkId,
      foreignField: _iomkjcbc.DocumentChunk.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iomkjcbc.DocumentChunkTable(tableRelation: foreignTableRelation),
    );
    return _chunk!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    conceptId,
    documentId,
    chunkId,
    pageNumber,
    excerpt,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'concept') {
      return concept;
    }
    if (relationField == 'document') {
      return document;
    }
    if (relationField == 'chunk') {
      return chunk;
    }
    return null;
  }
}

class ConceptSourceReferenceInclude extends _is.IncludeObject {
  ConceptSourceReferenceInclude._({
    _iirfap5y.ConceptInclude? concept,
    _i9xh86za.CourseDocumentInclude? document,
    _iomkjcbc.DocumentChunkInclude? chunk,
  }) {
    _concept = concept;
    _document = document;
    _chunk = chunk;
  }

  _iirfap5y.ConceptInclude? _concept;

  _i9xh86za.CourseDocumentInclude? _document;

  _iomkjcbc.DocumentChunkInclude? _chunk;

  @override
  Map<String, _is.Include?> get includes => {
    'concept': _concept,
    'document': _document,
    'chunk': _chunk,
  };

  @override
  _is.Table<_is.UuidValue?> get table => ConceptSourceReference.t;
}

class ConceptSourceReferenceIncludeList extends _is.IncludeList {
  ConceptSourceReferenceIncludeList._({
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConceptSourceReference.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ConceptSourceReference.t;
}

class ConceptSourceReferenceRepository {
  const ConceptSourceReferenceRepository._();

  final attachRow = const ConceptSourceReferenceAttachRowRepository._();

  /// Returns a list of [ConceptSourceReference]s matching the given query parameters.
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
  Future<List<ConceptSourceReference>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    _is.Transaction? transaction,
    ConceptSourceReferenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConceptSourceReference>(
      where: where?.call(ConceptSourceReference.t),
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConceptSourceReference]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ConceptSourceReference.t`.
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
  _ida.Stream<List<ConceptSourceReference>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    ConceptSourceReferenceInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConceptSourceReference>(
      where: where?.call(ConceptSourceReference.t),
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConceptSourceReference] matching the given query parameters.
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
  Future<ConceptSourceReference?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    int? offset,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    _is.Transaction? transaction,
    ConceptSourceReferenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConceptSourceReference>(
      where: where?.call(ConceptSourceReference.t),
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConceptSourceReference] by its [id] or null if no such row exists.
  Future<ConceptSourceReference?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ConceptSourceReferenceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConceptSourceReference>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConceptSourceReference]s in the list and returns the inserted rows.
  ///
  /// The returned [ConceptSourceReference]s will have their `id` fields set.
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
  Future<List<ConceptSourceReference>> insert(
    _is.DatabaseSession session,
    List<ConceptSourceReference> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConceptSourceReference>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConceptSourceReference] and returns the inserted row.
  ///
  /// The returned [ConceptSourceReference] will have its `id` field set.
  Future<ConceptSourceReference> insertRow(
    _is.DatabaseSession session,
    ConceptSourceReference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConceptSourceReference>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConceptSourceReference]s in the list and returns the resulting rows.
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
  /// The returned [ConceptSourceReference]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptSourceReference>> upsert(
    _is.DatabaseSession session,
    List<ConceptSourceReference> rows, {
    required _is.ColumnSelections<ConceptSourceReferenceTable> conflictColumns,
    _is.ColumnSelections<ConceptSourceReferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConceptSourceReference>(
      rows,
      conflictColumns: conflictColumns(ConceptSourceReference.t),
      updateColumns: updateColumns?.call(ConceptSourceReference.t),
      updateWhere: updateWhere?.call(ConceptSourceReference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConceptSourceReference] and returns the resulting row.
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
  /// The returned [ConceptSourceReference] will have its `id` field set.
  Future<ConceptSourceReference?> upsertRow(
    _is.DatabaseSession session,
    ConceptSourceReference row, {
    required _is.ColumnSelections<ConceptSourceReferenceTable> conflictColumns,
    _is.ColumnSelections<ConceptSourceReferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConceptSourceReference>(
      row,
      conflictColumns: conflictColumns(ConceptSourceReference.t),
      updateColumns: updateColumns?.call(ConceptSourceReference.t),
      updateWhere: updateWhere?.call(ConceptSourceReference.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConceptSourceReference]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptSourceReference>> update(
    _is.DatabaseSession session,
    List<ConceptSourceReference> rows, {
    _is.ColumnSelections<ConceptSourceReferenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConceptSourceReference>(
      rows,
      columns: columns?.call(ConceptSourceReference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConceptSourceReference]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConceptSourceReference> updateRow(
    _is.DatabaseSession session,
    ConceptSourceReference row, {
    _is.ColumnSelections<ConceptSourceReferenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConceptSourceReference>(
      row,
      columns: columns?.call(ConceptSourceReference.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConceptSourceReference] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConceptSourceReference?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ConceptSourceReferenceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConceptSourceReference>(
      id,
      columnValues: columnValues(ConceptSourceReference.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConceptSourceReference]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConceptSourceReference>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConceptSourceReferenceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ConceptSourceReferenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConceptSourceReference>(
      columnValues: columnValues(ConceptSourceReference.t.updateTable),
      where: where(ConceptSourceReference.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConceptSourceReference]s in the list and returns the deleted rows.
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
  Future<List<ConceptSourceReference>> delete(
    _is.DatabaseSession session,
    List<ConceptSourceReference> rows, {
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConceptSourceReference>(
      rows,
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConceptSourceReference].
  Future<ConceptSourceReference> deleteRow(
    _is.DatabaseSession session,
    ConceptSourceReference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConceptSourceReference>(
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
  Future<List<ConceptSourceReference>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptSourceReferenceTable> where,
    _is.OrderByBuilder<ConceptSourceReferenceTable>? orderBy,
    _is.OrderByListBuilder<ConceptSourceReferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConceptSourceReference>(
      where: where(ConceptSourceReference.t),
      orderBy: orderBy?.call(ConceptSourceReference.t),
      orderByList: orderByList?.call(ConceptSourceReference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConceptSourceReferenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConceptSourceReference>(
      where: where?.call(ConceptSourceReference.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConceptSourceReference] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConceptSourceReferenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConceptSourceReference>(
      where: where(ConceptSourceReference.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ConceptSourceReferenceAttachRowRepository {
  const ConceptSourceReferenceAttachRowRepository._();

  /// Creates a relation between the given [ConceptSourceReference] and [Concept]
  /// by setting the [ConceptSourceReference]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    ConceptSourceReference conceptSourceReference,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (conceptSourceReference.id == null) {
      throw ArgumentError.notNull('conceptSourceReference.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $conceptSourceReference = conceptSourceReference.copyWith(
      conceptId: concept.id,
    );
    await session.db.updateRow<ConceptSourceReference>(
      $conceptSourceReference,
      columns: [ConceptSourceReference.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ConceptSourceReference] and [CourseDocument]
  /// by setting the [ConceptSourceReference]'s foreign key `documentId` to refer to the [CourseDocument].
  Future<void> document(
    _is.DatabaseSession session,
    ConceptSourceReference conceptSourceReference,
    _i9xh86za.CourseDocument document, {
    _is.Transaction? transaction,
  }) async {
    if (conceptSourceReference.id == null) {
      throw ArgumentError.notNull('conceptSourceReference.id');
    }
    if (document.id == null) {
      throw ArgumentError.notNull('document.id');
    }

    var $conceptSourceReference = conceptSourceReference.copyWith(
      documentId: document.id,
    );
    await session.db.updateRow<ConceptSourceReference>(
      $conceptSourceReference,
      columns: [ConceptSourceReference.t.documentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ConceptSourceReference] and [DocumentChunk]
  /// by setting the [ConceptSourceReference]'s foreign key `chunkId` to refer to the [DocumentChunk].
  Future<void> chunk(
    _is.DatabaseSession session,
    ConceptSourceReference conceptSourceReference,
    _iomkjcbc.DocumentChunk chunk, {
    _is.Transaction? transaction,
  }) async {
    if (conceptSourceReference.id == null) {
      throw ArgumentError.notNull('conceptSourceReference.id');
    }
    if (chunk.id == null) {
      throw ArgumentError.notNull('chunk.id');
    }

    var $conceptSourceReference = conceptSourceReference.copyWith(
      chunkId: chunk.id,
    );
    await session.db.updateRow<ConceptSourceReference>(
      $conceptSourceReference,
      columns: [ConceptSourceReference.t.chunkId],
      transaction: transaction,
    );
  }
}
