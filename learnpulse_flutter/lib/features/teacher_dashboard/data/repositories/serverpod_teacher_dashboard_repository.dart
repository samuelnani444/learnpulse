import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart'
    show Client, TeacherCourseAnalyticsDto, TeacherCourseSummaryDto;

import '../../../../core/theme/app_colors.dart';
import '../../../courses/domain/validators/course_input_validator.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_dashboard_error.dart';
import '../../domain/models/teacher_student_record.dart';
import '../../domain/repositories/teacher_dashboard_repository.dart';
import '../mappers/teacher_dashboard_dto_mapper.dart';
import '../mappers/teacher_dashboard_error_mapper.dart';

/// Production [TeacherDashboardRepository] backed by generated Serverpod
/// `teacherDashboard` RPC endpoints.
///
/// Uses authenticated session identity on the server, opaque `studentEnrollmentId`
/// tokens for roster drill-down, never exposes student emails or raw user IDs,
/// and never falls back to mock fixtures on API failure.
class ServerpodTeacherDashboardRepository
    implements TeacherDashboardRepository {
  ServerpodTeacherDashboardRepository(
    this.client, {
    this.onUnauthorized,
    this.displayNameProvider,
    this.emailProvider,
  });

  static const int minPage = 1;
  static const int minPageSize = 1;
  static const int maxPageSize = 50;

  final Client client;
  final FutureOr<void> Function()? onUnauthorized;
  final String? Function()? displayNameProvider;
  final String? Function()? emailProvider;

  List<TeacherStudentSummary> _lastLoadedStudents = const [];
  final Map<String, String> _courseCodeById = {};
  final Map<String, String> _courseTitleById = {};

  @override
  Future<TeacherDashboardData> getDashboard({String? courseId}) {
    return _guard(() async {
      final normalizedScope = _validateOptionalCourseId(courseId);

      final summaryDto = await client.teacherDashboard.getDashboardSummary();
      final ownedCourses = summaryDto.courses;
      for (final course in ownedCourses) {
        _courseCodeById[course.courseId] = course.code;
        _courseTitleById[course.courseId] = course.title;
      }

      final profile = TeacherDashboardDtoMapper.buildProfile(
        displayName: displayNameProvider?.call() ?? '',
        email: emailProvider?.call() ?? '',
      );

      if (ownedCourses.isEmpty) {
        _lastLoadedStudents = const [];
        return TeacherDashboardData(
          profile: profile,
          courses: const [],
          analytics: TeacherDashboardDtoMapper.fromDashboardDto(summaryDto),
          students: const [],
          selectedCourseId: null,
          isDevelopmentFixture: false,
        );
      }

      if (normalizedScope != null) {
        return _loadScopedDashboard(
          profile: profile,
          ownedCourses: ownedCourses,
          targetCourseId: normalizedScope,
        );
      }

      return _loadAggregateDashboard(
        profile: profile,
        summaryDto: summaryDto,
        ownedCourses: ownedCourses,
      );
    });
  }

  Future<TeacherDashboardData> _loadScopedDashboard({
    required dynamic profile,
    required List<TeacherCourseSummaryDto> ownedCourses,
    required String targetCourseId,
  }) async {
    final analyticsFuture = client.teacherDashboard.getCourseAnalytics(
      targetCourseId,
    );
    final conceptsFuture = client.teacherDashboard.getCourseConceptAnalytics(
      targetCourseId,
    );
    final studentsFuture = client.teacherDashboard.getCourseStudentProgress(
      targetCourseId,
      page: 1,
      pageSize: TeacherDashboardDtoMapper.defaultStudentPageSize,
    );
    final improvementFuture = client.teacherDashboard
        .getCourseImprovementAnalytics(targetCourseId);
    final recoveryFuture = client.teacherDashboard.getCourseRecoveryAnalytics(
      targetCourseId,
    );
    final assessmentFuture = client.teacherDashboard
        .getCourseAssessmentAnalytics(targetCourseId);
    final activitiesFuture = client.teacherDashboard.getRecentCourseActivities(
      targetCourseId,
      limit: TeacherDashboardDtoMapper.defaultActivityPageSize,
      offset: 0,
    );

    final courseAnalyticsDto = await analyticsFuture;
    final conceptDtos = await conceptsFuture;
    final studentsDto = await studentsFuture;
    final improvementDto = await improvementFuture;
    final recoveryDto = await recoveryFuture;
    final assessmentDto = await assessmentFuture;
    final activitiesDto = await activitiesFuture;

    _courseCodeById[courseAnalyticsDto.courseId] =
        courseAnalyticsDto.courseCode;
    _courseTitleById[courseAnalyticsDto.courseId] = courseAnalyticsDto.title;

    final bottlenecks = conceptDtos
        .map(
          (item) => TeacherDashboardDtoMapper.fromConceptAnalyticsDto(
            item,
            courseId: targetCourseId,
            courseCode: courseAnalyticsDto.courseCode,
          ),
        )
        .toList();

    final studentPage = TeacherDashboardDtoMapper.fromPaginatedStudentsDto(
      studentsDto,
      courseId: targetCourseId,
      courseCode: courseAnalyticsDto.courseCode,
    );
    _lastLoadedStudents = studentPage.items;

    final scopedSummaryMatch = ownedCourses.where(
      (c) => c.courseId == targetCourseId,
    );
    final mappedCourses = [
      for (final course in ownedCourses)
        course.courseId == targetCourseId
            ? TeacherDashboardDtoMapper.fromCourseAnalyticsDto(
                courseAnalyticsDto,
                summary: course,
                assessmentAnalytics: assessmentDto,
                conceptCount: bottlenecks.length,
              )
            : TeacherDashboardDtoMapper.fromCourseSummaryDto(course),
      if (scopedSummaryMatch.isEmpty)
        TeacherDashboardDtoMapper.fromCourseAnalyticsDto(
          courseAnalyticsDto,
          assessmentAnalytics: assessmentDto,
          conceptCount: bottlenecks.length,
        ),
    ];

    final classAnalytics = TeacherDashboardDtoMapper.fromScopedAnalytics(
      totalOwnedCourses: ownedCourses.length,
      courseAnalytics: courseAnalyticsDto,
      conceptBottlenecks: bottlenecks,
      improvementAnalytics:
          TeacherDashboardDtoMapper.fromImprovementAnalyticsDto(improvementDto),
      recoveryAnalytics: TeacherDashboardDtoMapper.fromRecoverySummaryDto(
        recoveryDto,
      ),
      assessmentAnalytics: TeacherDashboardDtoMapper.fromAssessmentAnalyticsDto(
        assessmentDto,
      ),
      recentActivities: TeacherDashboardDtoMapper.fromPaginatedActivitiesDto(
        activitiesDto,
      ),
    );

    return TeacherDashboardData(
      profile: profile,
      courses: mappedCourses,
      analytics: classAnalytics,
      students: studentPage.items,
      selectedCourseId: targetCourseId,
      isDevelopmentFixture: false,
      currentStudentPage: studentPage.page,
      totalStudentCount: studentPage.totalCount,
      hasMoreStudents: studentPage.hasMore,
    );
  }

  Future<TeacherDashboardData> _loadAggregateDashboard({
    required dynamic profile,
    required dynamic summaryDto,
    required List<TeacherCourseSummaryDto> ownedCourses,
  }) async {
    final analyticsList = await Future.wait([
      for (final course in ownedCourses)
        client.teacherDashboard.getCourseAnalytics(course.courseId),
    ]);
    final analyticsById = <String, TeacherCourseAnalyticsDto>{
      for (final item in analyticsList) item.courseId: item,
    };

    final conceptLists = await Future.wait([
      for (final course in ownedCourses)
        client.teacherDashboard.getCourseConceptAnalytics(course.courseId),
    ]);

    final studentPages = await Future.wait([
      for (final course in ownedCourses)
        client.teacherDashboard.getCourseStudentProgress(
          course.courseId,
          page: 1,
          pageSize: TeacherDashboardDtoMapper.defaultStudentPageSize,
        ),
    ]);

    final bottlenecks = <ConceptBottleneckItem>[];
    final courses = <TeacherCourseSummary>[];
    final students = <TeacherStudentSummary>[];

    for (var i = 0; i < ownedCourses.length; i++) {
      final course = ownedCourses[i];
      final courseAnalytics = analyticsById[course.courseId];
      final courseConcepts = conceptLists[i];
      final studentPage = studentPages[i];

      for (final concept in courseConcepts) {
        bottlenecks.add(
          TeacherDashboardDtoMapper.fromConceptAnalyticsDto(
            concept,
            courseId: course.courseId,
            courseCode: course.code,
          ),
        );
      }

      for (final row in studentPage.items) {
        students.add(
          TeacherDashboardDtoMapper.fromStudentRowDto(
            row,
            courseId: course.courseId,
            courseCode: course.code,
          ),
        );
      }

      courses.add(
        TeacherDashboardDtoMapper.fromCourseSummaryDto(
          course,
          analytics: courseAnalytics,
          conceptCount: courseConcepts.length,
        ),
      );
    }

    _lastLoadedStudents = students;

    final primaryCourseId = ownedCourses.first.courseId;
    final improvementFuture = client.teacherDashboard
        .getCourseImprovementAnalytics(primaryCourseId);
    final recoveryFuture = client.teacherDashboard.getCourseRecoveryAnalytics(
      primaryCourseId,
    );
    final assessmentFuture = client.teacherDashboard
        .getCourseAssessmentAnalytics(primaryCourseId);
    final activitiesFuture = client.teacherDashboard.getRecentCourseActivities(
      primaryCourseId,
      limit: TeacherDashboardDtoMapper.defaultActivityPageSize,
      offset: 0,
    );

    final improvementDto = await improvementFuture;
    final recoveryDto = await recoveryFuture;
    final assessmentDto = await assessmentFuture;
    final activitiesDto = await activitiesFuture;

    final anyHasMoreStudents = studentPages.any((page) => page.hasMore);
    final totalStudentsAcrossPages = studentPages.fold<int>(
      0,
      (sum, page) => sum + page.totalCount,
    );

    return TeacherDashboardData(
      profile: profile,
      courses: courses,
      analytics: TeacherDashboardDtoMapper.fromDashboardDto(
        summaryDto,
        conceptBottlenecks: bottlenecks,
        improvementAnalytics:
            TeacherDashboardDtoMapper.fromImprovementAnalyticsDto(
              improvementDto,
            ),
        recoveryAnalytics: TeacherDashboardDtoMapper.fromRecoverySummaryDto(
          recoveryDto,
        ),
        assessmentAnalytics:
            TeacherDashboardDtoMapper.fromAssessmentAnalyticsDto(assessmentDto),
        recentActivities: TeacherDashboardDtoMapper.fromPaginatedActivitiesDto(
          activitiesDto,
        ),
      ),
      students: students,
      selectedCourseId: null,
      isDevelopmentFixture: false,
      currentStudentPage: 1,
      totalStudentCount: totalStudentsAcrossPages,
      hasMoreStudents: anyHasMoreStudents,
    );
  }

  @override
  Future<TeacherClassAnalyticsSummary> getDashboardSummary() {
    return _guard(() async {
      final summary = await client.teacherDashboard.getDashboardSummary();
      return TeacherDashboardDtoMapper.fromDashboardDto(summary);
    });
  }

  @override
  Future<List<TeacherCourseSummary>> getTeacherCourses() {
    return _guard(() async {
      final dtos = await client.teacherDashboard.getMyCoursesOverview();
      for (final course in dtos) {
        _courseCodeById[course.courseId] = course.code;
        _courseTitleById[course.courseId] = course.title;
      }
      return dtos.map(TeacherDashboardDtoMapper.fromCourseSummaryDto).toList();
    });
  }

  @override
  Future<TeacherCourseSummary> getCourseAnalytics(String courseId) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      final dto = await client.teacherDashboard.getCourseAnalytics(validId);
      _courseCodeById[dto.courseId] = dto.courseCode;
      _courseTitleById[dto.courseId] = dto.title;
      return TeacherDashboardDtoMapper.fromCourseAnalyticsDto(dto);
    });
  }

  @override
  Future<List<ConceptBottleneckItem>> getCourseConceptAnalytics(
    String courseId,
  ) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      final items = await client.teacherDashboard.getCourseConceptAnalytics(
        validId,
      );
      final code = _courseCodeById[validId] ?? '';
      return items
          .map(
            (item) => TeacherDashboardDtoMapper.fromConceptAnalyticsDto(
              item,
              courseId: validId,
              courseCode: code,
            ),
          )
          .toList();
    });
  }

  @override
  Future<TeacherCourseOverview> getCourseOverview(String courseId) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');

      final coursesFuture = client.teacherDashboard.getMyCoursesOverview();
      final analyticsFuture = client.teacherDashboard.getCourseAnalytics(
        validId,
      );
      final recoveryFuture = client.teacherDashboard.getCourseRecoveryAnalytics(
        validId,
      );
      final assessmentFuture = client.teacherDashboard
          .getCourseAssessmentAnalytics(validId);
      final improvementFuture = client.teacherDashboard
          .getCourseImprovementAnalytics(validId);

      final courses = await coursesFuture;
      final analytics = await analyticsFuture;
      final recovery = await recoveryFuture;
      final assessment = await assessmentFuture;
      final improvement = await improvementFuture;

      _courseCodeById[analytics.courseId] = analytics.courseCode;
      _courseTitleById[analytics.courseId] = analytics.title;

      TeacherCourseSummaryDto? matchedCourse;
      for (final course in courses) {
        if (course.courseId == validId) {
          matchedCourse = course;
          break;
        }
      }

      return TeacherDashboardDtoMapper.fromCourseOverviewDtos(
        analytics: analytics,
        summary: matchedCourse,
        recoveryDto: recovery,
        assessmentDto: assessment,
        improvementDto: improvement,
      );
    });
  }

  @override
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({String? courseId}) {
    return _guard(() async {
      final validId = _validateOptionalCourseId(courseId);
      if (validId == null) {
        return getDashboardSummary();
      }
      final analyticsFuture = client.teacherDashboard.getCourseAnalytics(
        validId,
      );
      final conceptsFuture = client.teacherDashboard.getCourseConceptAnalytics(
        validId,
      );
      final analytics = await analyticsFuture;
      final concepts = await conceptsFuture;
      return TeacherDashboardDtoMapper.fromScopedAnalytics(
        totalOwnedCourses: 1,
        courseAnalytics: analytics,
        conceptBottlenecks: concepts
            .map(
              (c) => TeacherDashboardDtoMapper.fromConceptAnalyticsDto(
                c,
                courseId: validId,
                courseCode: analytics.courseCode,
              ),
            )
            .toList(),
      );
    });
  }

  @override
  Future<PaginatedTeacherStudents> getCourseStudentProgress(
    String courseId, {
    int page = minPage,
    int pageSize = TeacherDashboardDtoMapper.defaultStudentPageSize,
  }) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      if (page < minPage) {
        throw const TeacherDashboardRepositoryException(
          kind: TeacherDashboardFailureKind.invalidInput,
          userMessage: 'Roster page must be at least $minPage.',
        );
      }
      if (pageSize < minPageSize || pageSize > maxPageSize) {
        throw const TeacherDashboardRepositoryException(
          kind: TeacherDashboardFailureKind.invalidInput,
          userMessage:
              'Roster page size must be between $minPageSize and $maxPageSize.',
        );
      }

      final result = await client.teacherDashboard.getCourseStudentProgress(
        validId,
        page: page,
        pageSize: pageSize,
      );
      return TeacherDashboardDtoMapper.fromPaginatedStudentsDto(
        result,
        courseId: validId,
        courseCode: _courseCodeById[validId] ?? '',
      );
    });
  }

  @override
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  }) {
    return _guard(() async {
      final validScope = _validateOptionalCourseId(courseId);
      List<TeacherStudentSummary> source = _lastLoadedStudents;

      if (source.isEmpty && validScope != null) {
        final firstPage = await getCourseStudentProgress(validScope);
        source = firstPage.items;
        _lastLoadedStudents = source;
      }

      var filtered = validScope == null
          ? List<TeacherStudentSummary>.of(source)
          : source.where((s) => s.courseId == validScope).toList();

      final normalizedQuery = query?.trim().toLowerCase() ?? '';
      if (normalizedQuery.isNotEmpty) {
        filtered = filtered.where((s) {
          return s.displayName.toLowerCase().contains(normalizedQuery) ||
              s.courseCode.toLowerCase().contains(normalizedQuery) ||
              s.academicSummary.toLowerCase().contains(normalizedQuery);
        }).toList();
      }

      return switch (filter) {
        StudentRiskFilter.all => filtered,
        StudentRiskFilter.atRisk =>
          filtered.where((s) => s.needsAttention).toList(),
        StudentRiskFilter.developing =>
          filtered
              .where((s) => s.masteryBand == MasteryBand.developing)
              .toList(),
        StudentRiskFilter.onTrack =>
          filtered
              .where(
                (s) =>
                    s.masteryBand == MasteryBand.proficient ||
                    s.masteryBand == MasteryBand.mastered,
              )
              .toList(),
      };
    });
  }

  @override
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  }) {
    return _guard(() async {
      final validCourseId = _requireUuid(courseId, fieldName: 'Course ID');
      final validEnrollmentId = _requireUuid(
        studentId,
        fieldName: 'Student Enrollment ID',
      );
      final dto = await client.teacherDashboard.getStudentCourseProgress(
        validCourseId,
        validEnrollmentId,
      );
      return TeacherDashboardDtoMapper.fromStudentDetailDto(
        dto,
        courseTitle: _courseTitleById[validCourseId],
      );
    });
  }

  @override
  Future<TeacherImprovementAnalytics> getCourseImprovementAnalytics(
    String courseId,
  ) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      final dto = await client.teacherDashboard.getCourseImprovementAnalytics(
        validId,
      );
      return TeacherDashboardDtoMapper.fromImprovementAnalyticsDto(dto);
    });
  }

  @override
  Future<TeacherRecoveryAnalytics> getCourseRecoveryAnalytics(String courseId) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      final dto = await client.teacherDashboard.getCourseRecoveryAnalytics(
        validId,
      );
      return TeacherDashboardDtoMapper.fromRecoverySummaryDto(dto);
    });
  }

  @override
  Future<TeacherAssessmentAnalytics> getCourseAssessmentAnalytics(
    String courseId,
  ) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      final dto = await client.teacherDashboard.getCourseAssessmentAnalytics(
        validId,
      );
      return TeacherDashboardDtoMapper.fromAssessmentAnalyticsDto(dto);
    });
  }

  @override
  Future<PaginatedCourseActivities> getRecentCourseActivities(
    String courseId, {
    int limit = TeacherDashboardDtoMapper.defaultActivityPageSize,
    int offset = 0,
  }) {
    return _guard(() async {
      final validId = _requireUuid(courseId, fieldName: 'Course ID');
      if (limit < minPageSize || limit > maxPageSize) {
        throw const TeacherDashboardRepositoryException(
          kind: TeacherDashboardFailureKind.invalidInput,
          userMessage:
              'Activity page size must be between $minPageSize and $maxPageSize.',
        );
      }
      if (offset < 0) {
        throw const TeacherDashboardRepositoryException(
          kind: TeacherDashboardFailureKind.invalidInput,
          userMessage: 'Activity offset must be non-negative.',
        );
      }
      final page = await client.teacherDashboard.getRecentCourseActivities(
        validId,
        limit: limit,
        offset: offset,
      );
      return TeacherDashboardDtoMapper.fromPaginatedActivitiesDto(page);
    });
  }

  String _requireUuid(String raw, {required String fieldName}) {
    final error = CourseInputValidator.validateUuid(raw, fieldName: fieldName);
    if (error != null) {
      throw TeacherDashboardRepositoryException(
        kind: TeacherDashboardFailureKind.invalidInput,
        userMessage: error,
      );
    }
    return raw.trim().toLowerCase();
  }

  String? _validateOptionalCourseId(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    return _requireUuid(raw, fieldName: 'Course ID');
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error) {
      final mapped = TeacherDashboardErrorMapper.map(error);
      if (mapped.isUnauthorized && onUnauthorized != null) {
        await onUnauthorized!();
      }
      throw mapped;
    }
  }
}
