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
import '../../assessments/models/question_type.dart' as _ic6tvmvb;
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../documents/models/course_document.dart' as _i9xh86za;
import '../../documents/models/document_chunk.dart' as _iomkjcbc;

/// Server-only reusable question grounded in an approved concept and source chunk.
///
/// Answer keys (`correctBooleanAnswer`, `QuestionOption.isCorrect`) and
/// `explanation` remain strictly server-only until after attempt submission.
abstract class Question
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Question._({
    this.id,
    required this.courseId,
    this.course,
    this.conceptId,
    this.concept,
    this.sourceChunkId,
    this.sourceChunk,
    this.sourceDocumentId,
    this.sourceDocument,
    this.sourcePageNumber,
    required this.type,
    required this.questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    this.correctBooleanAnswer,
    required this.explanation,
    required this.fingerprint,
    bool? createdByAi,
    this.modelName,
    this.promptVersion,
    DateTime? createdAt,
  }) : difficulty = difficulty ?? _iff3k3kv.DifficultyLevel.medium,
       marks = marks ?? 1.0,
       createdByAi = createdByAi ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Question({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? sourceChunkId,
    _iomkjcbc.DocumentChunk? sourceChunk,
    _is.UuidValue? sourceDocumentId,
    _i9xh86za.CourseDocument? sourceDocument,
    int? sourcePageNumber,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    bool? correctBooleanAnswer,
    required String explanation,
    required String fingerprint,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
  }) = _QuestionImpl;

  factory Question.fromJson(Map<String, dynamic> jsonSerialization) {
    return Question(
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
      conceptId: jsonSerialization['conceptId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['conceptId']),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      sourceChunkId: jsonSerialization['sourceChunkId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['sourceChunkId'],
            ),
      sourceChunk: jsonSerialization['sourceChunk'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iomkjcbc.DocumentChunk>(
              jsonSerialization['sourceChunk'],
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
      sourcePageNumber: jsonSerialization['sourcePageNumber'] as int?,
      type: _ic6tvmvb.QuestionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      questionText: jsonSerialization['questionText'] as String,
      difficulty: jsonSerialization['difficulty'] == null
          ? null
          : _iff3k3kv.DifficultyLevel.fromJson(
              (jsonSerialization['difficulty'] as String),
            ),
      marks: (jsonSerialization['marks'] as num?)?.toDouble(),
      correctBooleanAnswer: jsonSerialization['correctBooleanAnswer'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['correctBooleanAnswer'],
            ),
      explanation: jsonSerialization['explanation'] as String,
      fingerprint: jsonSerialization['fingerprint'] as String,
      createdByAi: jsonSerialization['createdByAi'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['createdByAi']),
      modelName: jsonSerialization['modelName'] as String?,
      promptVersion: jsonSerialization['promptVersion'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = QuestionTable();

  static const db = QuestionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? conceptId;

  _iirfap5y.Concept? concept;

  _is.UuidValue? sourceChunkId;

  _iomkjcbc.DocumentChunk? sourceChunk;

  _is.UuidValue? sourceDocumentId;

  _i9xh86za.CourseDocument? sourceDocument;

  int? sourcePageNumber;

  _ic6tvmvb.QuestionType type;

  String questionText;

  _iff3k3kv.DifficultyLevel difficulty;

  double marks;

  bool? correctBooleanAnswer;

  String explanation;

  String fingerprint;

  bool createdByAi;

  String? modelName;

  String? promptVersion;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Question]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Question copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedQuestion$course(),
    _is.UuidValue? conceptId = const _is.$UndefinedUuidValue(),
    _iirfap5y.Concept? concept = const _UndefinedQuestion$concept(),
    _is.UuidValue? sourceChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? sourceChunk =
        const _UndefinedQuestion$sourceChunk(),
    _is.UuidValue? sourceDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? sourceDocument =
        const _UndefinedQuestion$sourceDocument(),
    int? sourcePageNumber,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    bool? correctBooleanAnswer,
    String? explanation,
    String? fingerprint,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Question',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (conceptId != null) 'conceptId': conceptId?.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      if (sourceChunkId != null) 'sourceChunkId': sourceChunkId?.toJson(),
      if (sourceChunk != null) 'sourceChunk': sourceChunk?.toJson(),
      if (sourceDocumentId != null)
        'sourceDocumentId': sourceDocumentId?.toJson(),
      if (sourceDocument != null) 'sourceDocument': sourceDocument?.toJson(),
      if (sourcePageNumber != null) 'sourcePageNumber': sourcePageNumber,
      'type': type.toJson(),
      'questionText': questionText,
      'difficulty': difficulty.toJson(),
      'marks': marks,
      if (correctBooleanAnswer != null)
        'correctBooleanAnswer': correctBooleanAnswer,
      'explanation': explanation,
      'fingerprint': fingerprint,
      'createdByAi': createdByAi,
      if (modelName != null) 'modelName': modelName,
      if (promptVersion != null) 'promptVersion': promptVersion,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static QuestionInclude include({
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _iomkjcbc.DocumentChunkInclude? sourceChunk,
    _i9xh86za.CourseDocumentInclude? sourceDocument,
  }) {
    return QuestionInclude._(
      course: course,
      concept: concept,
      sourceChunk: sourceChunk,
      sourceDocument: sourceDocument,
    );
  }

  static QuestionIncludeList includeList({
    _is.WhereExpressionBuilder<QuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    QuestionInclude? include,
  }) {
    return QuestionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedQuestion$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedQuestion$course();
}

class _UndefinedQuestion$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedQuestion$concept();
}

class _UndefinedQuestion$sourceChunk extends _is.UndefinedSentinel
    implements _iomkjcbc.DocumentChunk {
  const _UndefinedQuestion$sourceChunk();
}

class _UndefinedQuestion$sourceDocument extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedQuestion$sourceDocument();
}

class _QuestionImpl extends Question {
  _QuestionImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? sourceChunkId,
    _iomkjcbc.DocumentChunk? sourceChunk,
    _is.UuidValue? sourceDocumentId,
    _i9xh86za.CourseDocument? sourceDocument,
    int? sourcePageNumber,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    bool? correctBooleanAnswer,
    required String explanation,
    required String fingerprint,
    bool? createdByAi,
    String? modelName,
    String? promptVersion,
    DateTime? createdAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         conceptId: conceptId,
         concept: concept,
         sourceChunkId: sourceChunkId,
         sourceChunk: sourceChunk,
         sourceDocumentId: sourceDocumentId,
         sourceDocument: sourceDocument,
         sourcePageNumber: sourcePageNumber,
         type: type,
         questionText: questionText,
         difficulty: difficulty,
         marks: marks,
         correctBooleanAnswer: correctBooleanAnswer,
         explanation: explanation,
         fingerprint: fingerprint,
         createdByAi: createdByAi,
         modelName: modelName,
         promptVersion: promptVersion,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Question]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Question copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedQuestion$course(),
    _is.UuidValue? conceptId = const _is.$UndefinedUuidValue(),
    _iirfap5y.Concept? concept = const _UndefinedQuestion$concept(),
    _is.UuidValue? sourceChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? sourceChunk =
        const _UndefinedQuestion$sourceChunk(),
    _is.UuidValue? sourceDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? sourceDocument =
        const _UndefinedQuestion$sourceDocument(),
    Object? sourcePageNumber = _Undefined,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    Object? correctBooleanAnswer = _Undefined,
    String? explanation,
    String? fingerprint,
    bool? createdByAi,
    Object? modelName = _Undefined,
    Object? promptVersion = _Undefined,
    DateTime? createdAt,
  }) {
    return Question(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      conceptId: conceptId is _is.UndefinedSentinel
          ? this.conceptId
          : conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      sourceChunkId: sourceChunkId is _is.UndefinedSentinel
          ? this.sourceChunkId
          : sourceChunkId,
      sourceChunk: sourceChunk is _is.UndefinedSentinel
          ? this.sourceChunk?.copyWith()
          : sourceChunk,
      sourceDocumentId: sourceDocumentId is _is.UndefinedSentinel
          ? this.sourceDocumentId
          : sourceDocumentId,
      sourceDocument: sourceDocument is _is.UndefinedSentinel
          ? this.sourceDocument?.copyWith()
          : sourceDocument,
      sourcePageNumber: sourcePageNumber is int?
          ? sourcePageNumber
          : this.sourcePageNumber,
      type: type ?? this.type,
      questionText: questionText ?? this.questionText,
      difficulty: difficulty ?? this.difficulty,
      marks: marks ?? this.marks,
      correctBooleanAnswer: correctBooleanAnswer is bool?
          ? correctBooleanAnswer
          : this.correctBooleanAnswer,
      explanation: explanation ?? this.explanation,
      fingerprint: fingerprint ?? this.fingerprint,
      createdByAi: createdByAi ?? this.createdByAi,
      modelName: modelName is String? ? modelName : this.modelName,
      promptVersion: promptVersion is String?
          ? promptVersion
          : this.promptVersion,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class QuestionUpdateTable extends _is.UpdateTable<QuestionTable> {
  QuestionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> sourceChunkId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.sourceChunkId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> sourceDocumentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.sourceDocumentId,
    value,
  );

  _is.ColumnValue<int, int> sourcePageNumber(int? value) => _is.ColumnValue(
    table.sourcePageNumber,
    value,
  );

  _is.ColumnValue<_ic6tvmvb.QuestionType, _ic6tvmvb.QuestionType> type(
    _ic6tvmvb.QuestionType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> questionText(String value) => _is.ColumnValue(
    table.questionText,
    value,
  );

  _is.ColumnValue<_iff3k3kv.DifficultyLevel, _iff3k3kv.DifficultyLevel>
  difficulty(_iff3k3kv.DifficultyLevel value) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<double, double> marks(double value) => _is.ColumnValue(
    table.marks,
    value,
  );

  _is.ColumnValue<bool, bool> correctBooleanAnswer(bool? value) =>
      _is.ColumnValue(
        table.correctBooleanAnswer,
        value,
      );

  _is.ColumnValue<String, String> explanation(String value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> fingerprint(String value) => _is.ColumnValue(
    table.fingerprint,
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
}

class QuestionTable extends _is.Table<_is.UuidValue?> {
  QuestionTable({super.tableRelation}) : super(tableName: 'question') {
    updateTable = QuestionUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    sourceChunkId = _is.ColumnUuid(
      'sourceChunkId',
      this,
    );
    sourceDocumentId = _is.ColumnUuid(
      'sourceDocumentId',
      this,
    );
    sourcePageNumber = _is.ColumnInt(
      'sourcePageNumber',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    questionText = _is.ColumnString(
      'questionText',
      this,
    );
    difficulty = _is.ColumnEnum(
      'difficulty',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    marks = _is.ColumnDouble(
      'marks',
      this,
      hasDefault: true,
    );
    correctBooleanAnswer = _is.ColumnBool(
      'correctBooleanAnswer',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    fingerprint = _is.ColumnString(
      'fingerprint',
      this,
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
  }

  late final QuestionUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnUuid sourceChunkId;

  _iomkjcbc.DocumentChunkTable? _sourceChunk;

  late final _is.ColumnUuid sourceDocumentId;

  _i9xh86za.CourseDocumentTable? _sourceDocument;

  late final _is.ColumnInt sourcePageNumber;

  late final _is.ColumnEnum<_ic6tvmvb.QuestionType> type;

  late final _is.ColumnString questionText;

  late final _is.ColumnEnum<_iff3k3kv.DifficultyLevel> difficulty;

  late final _is.ColumnDouble marks;

  late final _is.ColumnBool correctBooleanAnswer;

  late final _is.ColumnString explanation;

  late final _is.ColumnString fingerprint;

  late final _is.ColumnBool createdByAi;

  late final _is.ColumnString modelName;

  late final _is.ColumnString promptVersion;

  late final _is.ColumnDateTime createdAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: Question.t.courseId,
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
      field: Question.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _iomkjcbc.DocumentChunkTable get sourceChunk {
    if (_sourceChunk != null) return _sourceChunk!;
    _sourceChunk = _is.createRelationTable(
      relationFieldName: 'sourceChunk',
      field: Question.t.sourceChunkId,
      foreignField: _iomkjcbc.DocumentChunk.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iomkjcbc.DocumentChunkTable(tableRelation: foreignTableRelation),
    );
    return _sourceChunk!;
  }

  _i9xh86za.CourseDocumentTable get sourceDocument {
    if (_sourceDocument != null) return _sourceDocument!;
    _sourceDocument = _is.createRelationTable(
      relationFieldName: 'sourceDocument',
      field: Question.t.sourceDocumentId,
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
    conceptId,
    sourceChunkId,
    sourceDocumentId,
    sourcePageNumber,
    type,
    questionText,
    difficulty,
    marks,
    correctBooleanAnswer,
    explanation,
    fingerprint,
    createdByAi,
    modelName,
    promptVersion,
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
    if (relationField == 'sourceChunk') {
      return sourceChunk;
    }
    if (relationField == 'sourceDocument') {
      return sourceDocument;
    }
    return null;
  }
}

class QuestionInclude extends _is.IncludeObject {
  QuestionInclude._({
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
    _iomkjcbc.DocumentChunkInclude? sourceChunk,
    _i9xh86za.CourseDocumentInclude? sourceDocument,
  }) {
    _course = course;
    _concept = concept;
    _sourceChunk = sourceChunk;
    _sourceDocument = sourceDocument;
  }

  _ihz1wd4b.CourseInclude? _course;

  _iirfap5y.ConceptInclude? _concept;

  _iomkjcbc.DocumentChunkInclude? _sourceChunk;

  _i9xh86za.CourseDocumentInclude? _sourceDocument;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'concept': _concept,
    'sourceChunk': _sourceChunk,
    'sourceDocument': _sourceDocument,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Question.t;
}

class QuestionIncludeList extends _is.IncludeList {
  QuestionIncludeList._({
    _is.WhereExpressionBuilder<QuestionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Question.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Question.t;
}

class QuestionRepository {
  const QuestionRepository._();

  final attachRow = const QuestionAttachRowRepository._();

  final detachRow = const QuestionDetachRowRepository._();

  /// Returns a list of [Question]s matching the given query parameters.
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
  Future<List<Question>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    _is.Transaction? transaction,
    QuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Question>(
      where: where?.call(Question.t),
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Question]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Question.t`.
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
  _ida.Stream<List<Question>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    QuestionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Question>(
      where: where?.call(Question.t),
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Question] matching the given query parameters.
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
  Future<Question?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    _is.Transaction? transaction,
    QuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Question>(
      where: where?.call(Question.t),
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Question] by its [id] or null if no such row exists.
  Future<Question?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Question>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Question]s in the list and returns the inserted rows.
  ///
  /// The returned [Question]s will have their `id` fields set.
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
  Future<List<Question>> insert(
    _is.DatabaseSession session,
    List<Question> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Question>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Question] and returns the inserted row.
  ///
  /// The returned [Question] will have its `id` field set.
  Future<Question> insertRow(
    _is.DatabaseSession session,
    Question row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Question>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Question]s in the list and returns the resulting rows.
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
  /// The returned [Question]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Question>> upsert(
    _is.DatabaseSession session,
    List<Question> rows, {
    required _is.ColumnSelections<QuestionTable> conflictColumns,
    _is.ColumnSelections<QuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Question>(
      rows,
      conflictColumns: conflictColumns(Question.t),
      updateColumns: updateColumns?.call(Question.t),
      updateWhere: updateWhere?.call(Question.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Question] and returns the resulting row.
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
  /// The returned [Question] will have its `id` field set.
  Future<Question?> upsertRow(
    _is.DatabaseSession session,
    Question row, {
    required _is.ColumnSelections<QuestionTable> conflictColumns,
    _is.ColumnSelections<QuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Question>(
      row,
      conflictColumns: conflictColumns(Question.t),
      updateColumns: updateColumns?.call(Question.t),
      updateWhere: updateWhere?.call(Question.t),
      transaction: transaction,
    );
  }

  /// Updates all [Question]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Question>> update(
    _is.DatabaseSession session,
    List<Question> rows, {
    _is.ColumnSelections<QuestionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Question>(
      rows,
      columns: columns?.call(Question.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Question]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Question> updateRow(
    _is.DatabaseSession session,
    Question row, {
    _is.ColumnSelections<QuestionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Question>(
      row,
      columns: columns?.call(Question.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Question] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Question?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuestionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Question>(
      id,
      columnValues: columnValues(Question.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Question]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Question>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Question>(
      columnValues: columnValues(Question.t.updateTable),
      where: where(Question.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Question]s in the list and returns the deleted rows.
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
  Future<List<Question>> delete(
    _is.DatabaseSession session,
    List<Question> rows, {
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Question>(
      rows,
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Question].
  Future<Question> deleteRow(
    _is.DatabaseSession session,
    Question row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Question>(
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
  Future<List<Question>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionTable> where,
    _is.OrderByBuilder<QuestionTable>? orderBy,
    _is.OrderByListBuilder<QuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Question>(
      where: where(Question.t),
      orderBy: orderBy?.call(Question.t),
      orderByList: orderByList?.call(Question.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Question>(
      where: where?.call(Question.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Question] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Question>(
      where: where(Question.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuestionAttachRowRepository {
  const QuestionAttachRowRepository._();

  /// Creates a relation between the given [Question] and [Course]
  /// by setting the [Question]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    Question question,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $question = question.copyWith(courseId: course.id);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Question] and [Concept]
  /// by setting the [Question]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    Question question,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $question = question.copyWith(conceptId: concept.id);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Question] and [DocumentChunk]
  /// by setting the [Question]'s foreign key `sourceChunkId` to refer to the [DocumentChunk].
  Future<void> sourceChunk(
    _is.DatabaseSession session,
    Question question,
    _iomkjcbc.DocumentChunk sourceChunk, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }
    if (sourceChunk.id == null) {
      throw ArgumentError.notNull('sourceChunk.id');
    }

    var $question = question.copyWith(sourceChunkId: sourceChunk.id);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.sourceChunkId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Question] and [CourseDocument]
  /// by setting the [Question]'s foreign key `sourceDocumentId` to refer to the [CourseDocument].
  Future<void> sourceDocument(
    _is.DatabaseSession session,
    Question question,
    _i9xh86za.CourseDocument sourceDocument, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }
    if (sourceDocument.id == null) {
      throw ArgumentError.notNull('sourceDocument.id');
    }

    var $question = question.copyWith(sourceDocumentId: sourceDocument.id);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.sourceDocumentId],
      transaction: transaction,
    );
  }
}

class QuestionDetachRowRepository {
  const QuestionDetachRowRepository._();

  /// Detaches the relation between this [Question] and the [Concept] set in `concept`
  /// by setting the [Question]'s foreign key `conceptId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> concept(
    _is.DatabaseSession session,
    Question question, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $question = question.copyWith(conceptId: null);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.conceptId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [Question] and the [DocumentChunk] set in `sourceChunk`
  /// by setting the [Question]'s foreign key `sourceChunkId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> sourceChunk(
    _is.DatabaseSession session,
    Question question, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $question = question.copyWith(sourceChunkId: null);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.sourceChunkId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [Question] and the [CourseDocument] set in `sourceDocument`
  /// by setting the [Question]'s foreign key `sourceDocumentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> sourceDocument(
    _is.DatabaseSession session,
    Question question, {
    _is.Transaction? transaction,
  }) async {
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $question = question.copyWith(sourceDocumentId: null);
    await session.db.updateRow<Question>(
      $question,
      columns: [Question.t.sourceDocumentId],
      transaction: transaction,
    );
  }
}
