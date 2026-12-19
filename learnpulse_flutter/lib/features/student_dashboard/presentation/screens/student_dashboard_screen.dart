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
import '../../../gamification/presentation/controllers/gamification_controller.dart';
import '../../../gamification/presentation/screens/gamification_screen.dart';
import '../../../gamification/presentation/widgets/student_gamification_section.dart';
import '../../domain/models/course_summary.dart';
import '../../domain/models/recommended_activity.dart';
import '../controllers/student_dashboard_controller.dart';
import '../widgets/enrolled_courses_section.dart';
import '../widgets/learning_overview_section.dart';
import '../widgets/recent_activity_section.dart';
import '../widgets/recommended_activities_section.dart';
import '../widgets/student_profile_header.dart';
import '../widgets/upcoming_assessments_section.dart';
import '../widgets/weak_concepts_section.dart';

/// Responsive Student Dashboard screen consuming [StudentDashboardController].
///
/// The UI depends strictly on domain models and repository abstractions so real
/// Serverpod endpoints can replace development fixtures with zero screen edits.
class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({
    super.key,
    required this.controller,
    required this.onNavigate,
    this.authenticatedEmail,
    this.onToggleTheme,
    this.onSignOut,
    this.onOpenCourseCatalog,
    this.gamificationController,
  });

  final StudentDashboardController controller;
  final ValueChanged<AppRoute> onNavigate;
  final String? authenticatedEmail;
  final VoidCallback? onToggleTheme;
  final VoidCallback? onSignOut;
  final VoidCallback? onOpenCourseCatalog;
  final GamificationController? gamificationController;

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.controller.status == StudentDashboardStatus.initial) {
      widget.controller.load();
    }
    final gamification = widget.gamificationController;
    if (gamification != null &&
        gamification.status == GamificationStatus.initial) {
      gamification.load();
    }
  }

  @override
  void didUpdateWidget(covariant StudentDashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == StudentDashboardStatus.initial) {
      widget.controller.load();
    }
    final gamification = widget.gamificationController;
    if (gamification != null &&
        gamification != oldWidget.gamificationController &&
        gamification.status == GamificationStatus.initial) {
      gamification.load();
    }
  }

  void _openGamificationScreen() {
    final gamification = widget.gamificationController;
    if (gamification == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GamificationScreen(controller: gamification),
      ),
    );
  }

  Future<void> _openCourseDetail(EnrolledCourseSummary course) async {
    widget.controller.loadCourseDetails(course.courseId);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _CourseDetailsDialog(
          controller: widget.controller,
          fallbackCourse: course,
          onOpenRecovery: () {
            Navigator.of(dialogContext).pop();
            widget.onNavigate(AppRoute.studentRecovery);
          },
          onOpenAssessments: () {
            Navigator.of(dialogContext).pop();
            widget.onNavigate(AppRoute.studentAssessments);
          },
        );
      },
    );
    if (mounted) {
      widget.controller.clearCourseDetail();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return switch (controller.status) {
          StudentDashboardStatus.initial ||
          StudentDashboardStatus.loading => const LoadingStateView(
            message: 'Loading your student learning overview...',
          ),
          StudentDashboardStatus.error => ErrorStateView(
            title: 'Could not load student dashboard',
            message:
                controller.errorMessage ??
                'Unable to retrieve your learning overview.',
            onRetry: controller.load,
          ),
          StudentDashboardStatus.empty => SingleChildScrollView(
            child: PageContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  EmptyStateView(
                    icon: Icons.school_outlined,
                    title: 'Your dashboard is ready for your first course',
                    message:
                        'Enroll in a published course or complete an initial diagnostic to unlock '
                        'mastery insights and recovery plans.',
                    actionLabel: widget.onOpenCourseCatalog != null
                        ? 'Browse Course Catalog'
                        : 'Refresh dashboard',
                    onAction: widget.onOpenCourseCatalog ?? controller.load,
                  ),
                  if (widget.gamificationController != null) ...[
                    const SizedBox(height: AppSpacing.lg),
                    StudentGamificationSection(
                      controller: widget.gamificationController!,
                      onOpenDetails: _openGamificationScreen,
                    ),
                  ],
                ],
              ),
            ),
          ),
          StudentDashboardStatus.loaded => _buildLoadedContent(context),
        };
      },
    );
  }

  Widget _buildLoadedContent(BuildContext context) {
    final controller = widget.controller;
    final data = controller.data!;
    final isDesktop = Breakpoints.isDesktop(context);

    final primaryColumns = isDesktop
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    UpcomingAssessmentsSection(
                      assessments: data.upcomingAssessments,
                      onViewAssessments: () =>
                          widget.onNavigate(AppRoute.studentAssessments),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    WeakConceptsSection(
                      concepts: data.weakConcepts,
                      onSelectAction: (concept) {
                        widget.onNavigate(
                          concept.targetRouteHint == 'assessments'
                              ? AppRoute.studentAssessments
                              : AppRoute.studentRecovery,
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RecommendedActivitiesSection(
                      recommendations: data.recommendations,
                      onOpenRecommendation: (item) {
                        widget.onNavigate(
                          item.kind == RecommendedActivityKind.practiceQuiz
                              ? AppRoute.studentAssessments
                              : AppRoute.studentRecovery,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    RecentActivitySection(
                      activities: data.recentActivities,
                      hasMore: controller.hasMoreActivities,
                      isLoadingMore: controller.isLoadingMoreActivities,
                      loadMoreError: controller.activitiesError,
                      onLoadMore: controller.loadMoreActivities,
                    ),
                  ],
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              UpcomingAssessmentsSection(
                assessments: data.upcomingAssessments,
                onViewAssessments: () =>
                    widget.onNavigate(AppRoute.studentAssessments),
              ),
              const SizedBox(height: AppSpacing.md),
              WeakConceptsSection(
                concepts: data.weakConcepts,
                onSelectAction: (concept) {
                  widget.onNavigate(
                    concept.targetRouteHint == 'assessments'
                        ? AppRoute.studentAssessments
                        : AppRoute.studentRecovery,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
              RecommendedActivitiesSection(
                recommendations: data.recommendations,
                onOpenRecommendation: (item) {
                  widget.onNavigate(
                    item.kind == RecommendedActivityKind.practiceQuiz
                        ? AppRoute.studentAssessments
                        : AppRoute.studentRecovery,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
              RecentActivitySection(
                activities: data.recentActivities,
                hasMore: controller.hasMoreActivities,
                isLoadingMore: controller.isLoadingMoreActivities,
                loadMoreError: controller.activitiesError,
                onLoadMore: controller.loadMoreActivities,
              ),
            ],
          );

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (data.isDevelopmentFixture) ...[
              StatusBanner(
                key: const ValueKey('dev_fixture_banner'),
                title: 'Development Preview Data',
                message:
                    data.dataSourceNotice ??
                    'Temporary mock fixtures are active while backend endpoints are in progress.',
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
            StudentProfileHeader(
              profile: data.profile,
              authenticatedEmail: widget.authenticatedEmail,
              onRefresh: () => controller.load(refresh: true),
              isRefreshing: controller.isRefreshing,
              onToggleTheme: widget.onToggleTheme,
              onSignOut: widget.onSignOut,
            ),
            const SizedBox(height: AppSpacing.lg),
            LearningOverviewSection(
              overview: data.overview,
              trends: data.progressTrends,
            ),
            if (widget.gamificationController != null) ...[
              const SizedBox(height: AppSpacing.lg),
              StudentGamificationSection(
                controller: widget.gamificationController!,
                onOpenDetails: _openGamificationScreen,
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            EnrolledCoursesSection(
              courses: data.enrolledCourses,
              onInspectCourse: _openCourseDetail,
              onOpenCatalog: widget.onOpenCourseCatalog,
            ),
            const SizedBox(height: AppSpacing.lg),
            primaryColumns,
          ],
        ),
      ),
    );
  }
}

class _CourseDetailsDialog extends StatelessWidget {
  const _CourseDetailsDialog({
    required this.controller,
    required this.fallbackCourse,
    required this.onOpenRecovery,
    required this.onOpenAssessments,
  });

  final StudentDashboardController controller;
  final EnrolledCourseSummary fallbackCourse;
  final VoidCallback onOpenRecovery;
  final VoidCallback onOpenAssessments;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final detail = controller.selectedCourseDetail;
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text('${fallbackCourse.code} · ${fallbackCourse.title}'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: controller.isLoadingCourseDetail
                ? const SizedBox(
                    height: 140,
                    child: LoadingStateView(
                      message: 'Loading course details...',
                      compact: true,
                    ),
                  )
                : controller.courseDetailError != null
                ? ErrorStateView(
                    message: controller.courseDetailError!,
                    onRetry: () =>
                        controller.loadCourseDetails(fallbackCourse.courseId),
                  )
                : detail == null
                ? const SizedBox.shrink()
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MasteryBandBadge(
                          band: detail.course.masteryBand,
                          scorePercentage:
                              detail.course.masteryBand ==
                                  MasteryBand.unassessed
                              ? null
                              : detail.course.averageMasteryPercent,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          detail.description,
                          style: context.textStyles.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Key Concepts',
                          style: context.textStyles.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        for (final item in detail.conceptHighlights)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Icon(
                                    Icons.circle,
                                    size: 6,
                                    color: colors.brand,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: context.textStyles.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: AppSpacing.md),
                        StatusBanner(
                          title: 'Latest Milestone',
                          message:
                              '${detail.recentMilestone} · '
                              '${detail.activeRecoveryTaskCount} active recovery task(s)',
                          tone: BannerTone.info,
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
              onPressed: onOpenAssessments,
              child: const Text('Assessments'),
            ),
            FilledButton(
              onPressed: onOpenRecovery,
              child: const Text('Recovery Plan'),
            ),
          ],
        );
      },
    );
  }
}
