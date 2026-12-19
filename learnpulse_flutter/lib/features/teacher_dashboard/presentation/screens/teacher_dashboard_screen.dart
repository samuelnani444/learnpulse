// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/routing/app_route.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_student_record.dart';
import '../controllers/teacher_dashboard_controller.dart';
import '../widgets/teacher_class_analytics_section.dart';
import '../widgets/teacher_courses_section.dart';
import '../widgets/teacher_header.dart';
import '../widgets/teacher_overview_section.dart';
import '../widgets/teacher_student_management_section.dart';

/// Responsive Teacher Dashboard screen consuming [TeacherDashboardController].
///
/// Consumes abstract repository interfaces so future Serverpod endpoints can
/// replace development fixtures without modifying UI components.
class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({
    super.key,
    required this.controller,
    required this.onNavigate,
    this.authenticatedEmail,
    this.onToggleTheme,
    this.onSignOut,
    this.onManageCourses,
  });

  final TeacherDashboardController controller;
  final ValueChanged<AppRoute> onNavigate;
  final String? authenticatedEmail;
  final VoidCallback? onToggleTheme;
  final VoidCallback? onSignOut;
  final VoidCallback? onManageCourses;

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.controller.status == TeacherDashboardStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant TeacherDashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller &&
        widget.controller.status == TeacherDashboardStatus.initial) {
      widget.controller.load();
    }
  }

  Future<void> _openCourseOverview(TeacherCourseSummary course) async {
    widget.controller.loadCourseOverview(course.courseId);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _CourseOverviewDialog(
          controller: widget.controller,
          fallbackCourse: course,
          onFilterDashboard: () {
            Navigator.of(dialogContext).pop();
            widget.controller.selectCourse(course.courseId);
          },
          onOpenMaterials: () {
            Navigator.of(dialogContext).pop();
            widget.onNavigate(AppRoute.teacherMaterials);
          },
        );
      },
    );
    if (mounted) {
      widget.controller.clearCourseOverview();
    }
  }

  Future<void> _openStudentPerformance(TeacherStudentSummary student) async {
    widget.controller.loadStudentPerformanceDetails(student);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _StudentPerformanceDialog(
          controller: widget.controller,
          fallbackStudent: student,
          onOpenAnalytics: () {
            Navigator.of(dialogContext).pop();
            widget.onNavigate(AppRoute.teacherAnalytics);
          },
        );
      },
    );
    if (mounted) {
      widget.controller.clearStudentDetail();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return switch (controller.status) {
          TeacherDashboardStatus.initial ||
          TeacherDashboardStatus.loading => const LoadingStateView(
            message: 'Loading your instructor overview...',
          ),
          TeacherDashboardStatus.error => ErrorStateView(
            title: 'Could not load teacher dashboard',
            message:
                controller.errorMessage ??
                'Unable to retrieve cohort analytics.',
            onRetry: controller.load,
          ),
          TeacherDashboardStatus.empty => EmptyStateView(
            icon: Icons.co_present_outlined,
            title: 'No courses assigned yet',
            message:
                'Courses you instruct or manage will populate class analytics and roster details here.',
            actionLabel: widget.onManageCourses != null
                ? 'Manage Courses'
                : 'Refresh overview',
            onAction: widget.onManageCourses ?? controller.load,
          ),
          TeacherDashboardStatus.loaded => _buildLoadedContent(context),
        };
      },
    );
  }

  Widget _buildLoadedContent(BuildContext context) {
    final controller = widget.controller;
    final data = controller.data!;
    final isDesktop = Breakpoints.isDesktop(context);

    final studentSection = TeacherStudentManagementSection(
      students: controller.filteredStudents,
      searchQuery: controller.searchQuery,
      riskFilter: controller.riskFilter,
      isFiltering: controller.isFilteringRoster,
      onSearchChanged: controller.updateSearchQuery,
      onFilterChanged: controller.updateRiskFilter,
      onInspectStudent: _openStudentPerformance,
      hasMoreStudents: controller.hasMoreStudents,
      isLoadingMoreStudents: controller.isLoadingMoreStudents,
      paginationError: controller.studentsPaginationError,
      onLoadMoreStudents: controller.loadMoreStudents,
    );

    final analyticsSection = TeacherClassAnalyticsSection(
      bottlenecks: data.analytics.conceptBottlenecks,
      onOpenMaterials: () => widget.onNavigate(AppRoute.teacherMaterials),
      onOpenDetailedAnalytics: () =>
          widget.onNavigate(AppRoute.teacherAnalytics),
      improvementAnalytics: data.analytics.improvementAnalytics,
      recoveryAnalytics: data.analytics.recoveryAnalytics,
      assessmentAnalytics: data.analytics.assessmentAnalytics,
      recentActivities: data.analytics.recentActivities,
      hasMoreActivities: controller.hasMoreActivities,
      isLoadingMoreActivities: controller.isLoadingMoreActivities,
      activitiesError: controller.activitiesPaginationError,
      onLoadMoreActivities: controller.loadMoreCourseActivities,
    );

    final mainColumns = isDesktop
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 7, child: studentSection),
              const SizedBox(width: AppSpacing.lg),
              Expanded(flex: 5, child: analyticsSection),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              analyticsSection,
              const SizedBox(height: AppSpacing.md),
              studentSection,
            ],
          );

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (data.isDevelopmentFixture) ...[
              StatusBanner(
                key: const ValueKey('teacher_dev_fixture_banner'),
                title: 'Development Preview Data',
                message:
                    data.dataSourceNotice ??
                    'Temporary teacher mock fixtures are active while backend endpoints are in progress.',
                tone: BannerTone.warning,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            for (final warning in data.partialWarnings) ...[
              StatusBanner(
                title: 'Partial Refresh Warning',
                message: warning,
                tone: BannerTone.warning,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            TeacherHeader(
              profile: data.profile,
              courses: data.courses,
              selectedCourseId: controller.selectedCourseId,
              onSelectCourse: controller.selectCourse,
              onRefresh: () => controller.load(refresh: true),
              isRefreshing: controller.isRefreshing,
              authenticatedEmail: widget.authenticatedEmail,
              onToggleTheme: widget.onToggleTheme,
              onSignOut: widget.onSignOut,
            ),
            const SizedBox(height: AppSpacing.lg),
            TeacherOverviewSection(analytics: data.analytics),
            const SizedBox(height: AppSpacing.lg),
            TeacherCoursesSection(
              courses: data.courses,
              selectedCourseId: controller.selectedCourseId,
              onInspectCourse: _openCourseOverview,
              onFilterCourse: controller.selectCourse,
              onManageCourses: widget.onManageCourses,
            ),
            const SizedBox(height: AppSpacing.lg),
            mainColumns,
          ],
        ),
      ),
    );
  }
}

class _CourseOverviewDialog extends StatelessWidget {
  const _CourseOverviewDialog({
    required this.controller,
    required this.fallbackCourse,
    required this.onFilterDashboard,
    required this.onOpenMaterials,
  });

  final TeacherDashboardController controller;
  final TeacherCourseSummary fallbackCourse;
  final VoidCallback onFilterDashboard;
  final VoidCallback onOpenMaterials;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final overview = controller.selectedCourseOverview;
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text('${fallbackCourse.code} · ${fallbackCourse.title}'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: controller.isLoadingCourseOverview
                ? const SizedBox(
                    height: 140,
                    child: LoadingStateView(
                      message: 'Loading course overview...',
                      compact: true,
                    ),
                  )
                : controller.courseOverviewError != null
                ? ErrorStateView(
                    message: controller.courseOverviewError!,
                    onRetry: () =>
                        controller.loadCourseOverview(fallbackCourse.courseId),
                  )
                : overview == null
                ? const SizedBox.shrink()
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: AppSpacing.xs,
                          children: [
                            MasteryBandBadge(
                              band: overview.course.masteryBand,
                              scorePercentage:
                                  overview.course.masteryBand ==
                                      MasteryBand.unassessed
                                  ? null
                                  : overview.course.averageMasteryPercent,
                            ),
                            if (overview.course.inviteCode.isNotEmpty)
                              Chip(
                                label: Text(
                                  'Invite: ${overview.course.inviteCode}',
                                ),
                              )
                            else
                              Chip(
                                label: Text(
                                  overview.course.isPublished
                                      ? 'Published'
                                      : 'Draft',
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          overview.description,
                          style: context.textStyles.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _DetailFact(
                          label: 'Top Cohort Bottleneck',
                          value: overview.topBottleneckConcept,
                        ),
                        _DetailFact(
                          label: 'Latest Source PDF',
                          value: overview.recentDocumentTitle,
                        ),
                        _DetailFact(
                          label: 'Upcoming Assessment',
                          value: overview.upcomingDeadlineTitle,
                        ),
                        _DetailFact(
                          label: 'Active Recovery Plans',
                          value: '${overview.activeRecoveryPlanCount} students',
                        ),
                        if (overview.assessmentAnalytics != null)
                          _DetailFact(
                            label:
                                overview
                                    .assessmentAnalytics!
                                    .areSubmittedAttemptsProvisional
                                ? 'Submitted Attempts (Provisional)'
                                : 'Submitted Attempts',
                            value:
                                '${overview.assessmentAnalytics!.totalSubmittedAttempts}',
                          ),
                      ],
                    ),
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            OutlinedButton(
              onPressed: onOpenMaterials,
              child: const Text('Materials & PDFs'),
            ),
            FilledButton(
              onPressed: onFilterDashboard,
              child: const Text('Scope Dashboard'),
            ),
          ],
        );
      },
    );
  }
}

class _StudentPerformanceDialog extends StatelessWidget {
  const _StudentPerformanceDialog({
    required this.controller,
    required this.fallbackStudent,
    required this.onOpenAnalytics,
  });

  final TeacherDashboardController controller;
  final TeacherStudentSummary fallbackStudent;
  final VoidCallback onOpenAnalytics;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final detail = controller.selectedStudentDetail;
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text(fallbackStudent.displayName),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: controller.isLoadingStudentDetail
                ? const SizedBox(
                    height: 160,
                    child: LoadingStateView(
                      message: 'Loading student performance details...',
                      compact: true,
                    ),
                  )
                : controller.studentDetailError != null
                ? ErrorStateView(
                    message: controller.studentDetailError!,
                    onRetry: () => controller.loadStudentPerformanceDetails(
                      fallbackStudent,
                    ),
                  )
                : detail == null
                ? const SizedBox.shrink()
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${detail.student.courseCode} · ${detail.courseTitle}',
                          style: context.textStyles.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: AppSpacing.xs,
                          children: [
                            MasteryBandBadge(
                              band: detail.student.masteryBand,
                              scorePercentage:
                                  !detail.student.isMasteryAssessed ||
                                      detail.student.masteryBand ==
                                          MasteryBand.unassessed
                                  ? null
                                  : detail.student.overallMasteryPercent,
                            ),
                            Chip(
                              label: Text(
                                'Recovery: ${detail.completedRecoveryTasks}/${detail.totalRecoveryTasks} done',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Concept Breakdown',
                          style: context.textStyles.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        if (detail.conceptScores.isEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              'No concept gaps or reassessment deltas recorded yet.',
                              style: context.textStyles.bodySmall,
                            ),
                          )
                        else
                          for (final concept in detail.conceptScores) ...[
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    concept.conceptTitle,
                                    style: context.textStyles.bodySmall,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                MasteryBandBadge(
                                  band: concept.band,
                                  scorePercentage:
                                      !concept.isAssessed ||
                                          concept.band == MasteryBand.unassessed
                                      ? null
                                      : concept.masteryPercent,
                                  compact: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                          ],
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Recent Graded Assessments',
                          style: context.textStyles.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        if (detail.recentAssessments.isEmpty)
                          Text(
                            'No graded assessment submissions yet.',
                            style: context.textStyles.bodySmall,
                          )
                        else
                          for (final asm in detail.recentAssessments)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      asm.assessmentTitle,
                                      style: context.textStyles.bodySmall,
                                    ),
                                  ),
                                  Text(
                                    '${asm.scorePercent.round()}%',
                                    style: context.textStyles.labelMedium,
                                  ),
                                ],
                              ),
                            ),
                        const SizedBox(height: AppSpacing.md),
                        if (detail.reassessments.isNotEmpty) ...[
                          Text(
                            'Reassessments',
                            style: context.textStyles.titleSmall,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          for (final item in detail.reassessments)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.title} (${item.statusLabel})',
                                      style: context.textStyles.bodySmall,
                                    ),
                                  ),
                                  Text(
                                    item.isTargetConceptCountAvailable &&
                                            item.targetConceptCount != null
                                        ? '${item.targetConceptCount} target concepts'
                                        : 'Target concepts: Unavailable',
                                    style: context.textStyles.labelSmall,
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                        StatusBanner(
                          title:
                              'Recovery Status · ${detail.recoveryPlanStatus}',
                          message: detail.teacherNote,
                          tone: detail.student.needsAttention
                              ? BannerTone.warning
                              : BannerTone.info,
                        ),
                      ],
                    ),
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: onOpenAnalytics,
              child: const Text('Open Class Analytics'),
            ),
          ],
        );
      },
    );
  }
}

class _DetailFact extends StatelessWidget {
  const _DetailFact({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(label, style: context.textStyles.labelMedium),
          ),
          Expanded(
            child: Text(value, style: context.textStyles.bodySmall),
          ),
        ],
      ),
    );
  }
}
