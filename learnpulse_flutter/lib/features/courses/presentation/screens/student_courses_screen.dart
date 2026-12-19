// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/course_models.dart';
import '../controllers/student_courses_controller.dart';

/// Responsive screen for Student Course Catalog discovery, course details &
/// subjects inspection, self-enrollment, withdrawal, and enrollment history.
class StudentCoursesScreen extends StatefulWidget {
  const StudentCoursesScreen({
    super.key,
    required this.controller,
  });

  final StudentCoursesController controller;

  @override
  State<StudentCoursesScreen> createState() => _StudentCoursesScreenState();
}

class _StudentCoursesScreenState extends State<StudentCoursesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
    if (!widget.controller.isLoading) {
      widget.controller.loadAll();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openCourseDetails(CourseCatalogItem item) async {
    widget.controller.inspectCourse(item);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _StudentCourseDetailDialog(
        controller: widget.controller,
        onEnroll: () => widget.controller.enroll(item.courseId),
        onConfirmWithdraw: () async {
          Navigator.of(dialogContext).pop();
          await _confirmWithdraw(
            courseId: item.courseId,
            courseCode: item.code,
            courseTitle: item.title,
          );
        },
      ),
    );
    if (mounted) {
      widget.controller.clearDetails();
    }
  }

  Future<void> _confirmWithdraw({
    required String courseId,
    required String courseCode,
    required String courseTitle,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final colors = dialogContext.lpColors;
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text('Withdraw from $courseCode?'),
          content: Text(
            'You are about to withdraw from "$courseTitle". You can re-enroll later while the course remains published.',
            style: dialogContext.textStyles.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              child: const Text('Withdraw'),
            ),
          ],
        );
      },
    );
    if (confirmed == true && mounted) {
      await widget.controller.withdraw(courseId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        elevation: 0,
        title: Text(
          'Course Catalog & Enrollments',
          style: context.textStyles.titleLarge,
        ),
        actions: [
          ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) {
              return IconButton(
                key: const ValueKey('student_courses_refresh_button'),
                tooltip: 'Refresh courses',
                onPressed: widget.controller.isLoading
                    ? null
                    : () => widget.controller.loadAll(),
                icon: const Icon(Icons.refresh),
              );
            },
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final controller = widget.controller;
          if (controller.isLoading && !controller.hasLoaded) {
            return const LoadingStateView(
              message: 'Loading available courses and enrollments...',
            );
          }

          if (controller.errorMessage != null && !controller.hasLoaded) {
            return ErrorStateView(
              title: 'Could not load courses',
              message: controller.errorMessage!,
              onRetry: controller.loadAll,
            );
          }

          return _buildBody(context, controller);
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    StudentCoursesController controller,
  ) {
    final isMobile = Breakpoints.isMobile(context);
    final filteredCatalog = controller.filteredCatalog;

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (controller.isLoading) ...[
              const LinearProgressIndicator(minHeight: 2),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.isDevelopmentFixture) ...[
              const StatusBanner(
                key: ValueKey('student_courses_dev_banner'),
                tone: BannerTone.warning,
                title: 'Development Preview Data',
                message:
                    'Offline demo preview is active. Course catalog and enrollment changes are stored locally in development fixtures.',
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.errorMessage != null) ...[
              StatusBanner(
                tone: BannerTone.danger,
                title: 'Refresh Failed',
                message: controller.errorMessage!,
                action: TextButton(
                  onPressed: () => controller.loadAll(preserveFeedback: true),
                  child: const Text('Retry'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.actionError != null) ...[
              StatusBanner(
                key: const ValueKey('student_courses_action_error'),
                tone: BannerTone.danger,
                title: 'Enrollment Action Failed',
                message: controller.actionError!,
                action: TextButton(
                  onPressed: controller.clearFeedback,
                  child: const Text('Dismiss'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.successMessage != null) ...[
              StatusBanner(
                key: const ValueKey('student_courses_success_banner'),
                tone: BannerTone.success,
                title: 'Enrollment Updated',
                message: controller.successMessage!,
                action: TextButton(
                  onPressed: controller.clearFeedback,
                  child: const Text('Dismiss'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            SectionHeader(
              isPageTitle: true,
              title: 'Published Course Catalog',
              subtitle:
                  'Browse available courses, inspect syllabi and subjects, and manage your enrollments.',
              trailing: OutlinedButton.icon(
                onPressed: controller.isLoading
                    ? null
                    : () => controller.loadAll(preserveFeedback: true),
                icon: controller.isLoading
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh, size: 17),
                label: const Text('Refresh'),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: isMobile ? double.infinity : 300,
                  child: TextField(
                    key: const ValueKey('student_courses_search_field'),
                    controller: _searchController,
                    onChanged: controller.setSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Search by code, title, or instructor',
                      prefixIcon: const Icon(Icons.search, size: 19),
                      suffixIcon: controller.searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                controller.setSearchQuery('');
                              },
                              icon: const Icon(Icons.clear, size: 18),
                              tooltip: 'Clear search',
                            )
                          : null,
                    ),
                  ),
                ),
                for (final filter in StudentCatalogFilter.values)
                  ChoiceChip(
                    key: ValueKey('student_catalog_filter_${filter.name}'),
                    label: Text(_filterLabel(filter)),
                    selected: controller.filter == filter,
                    onSelected: (_) => controller.setFilter(filter),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            if (controller.catalog.isEmpty)
              const AppCard(
                child: EmptyStateView(
                  icon: Icons.library_books_outlined,
                  title: 'No published courses available',
                  message:
                      'Published courses from instructors will appear here once they become available for enrollment.',
                ),
              )
            else if (filteredCatalog.isEmpty)
              AppCard(
                child: EmptyStateView(
                  icon: Icons.filter_list_off_outlined,
                  title: 'No courses match your filters',
                  message:
                      'Clear your search term or switch catalog filters to view all published courses.',
                  actionLabel: 'Show All Courses',
                  onAction: () {
                    _searchController.clear();
                    controller.setSearchQuery('');
                    controller.setFilter(StudentCatalogFilter.all);
                  },
                ),
              )
            else
              ResponsiveGrid(
                desktopColumns: 3,
                tabletColumns: 2,
                mobileColumns: 1,
                children: [
                  for (final course in filteredCatalog)
                    _CatalogCourseCard(
                      item: course,
                      mastery: controller.masteryForCourse(course.courseId),
                      isBusy: controller.actionCourseId == course.courseId,
                      onInspect: () => _openCourseDetails(course),
                      onEnroll: () => controller.enroll(course.courseId),
                      onWithdraw: () => _confirmWithdraw(
                        courseId: course.courseId,
                        courseCode: course.code,
                        courseTitle: course.title,
                      ),
                    ),
                ],
              ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(
              title: 'My Enrollment History',
              subtitle:
                  'Active and withdrawn course registrations tracked on your account',
            ),
            const SizedBox(height: AppSpacing.md),
            if (controller.enrollments.isEmpty)
              const AppCard(
                child: EmptyStateView(
                  icon: Icons.assignment_turned_in_outlined,
                  title: 'No enrollments recorded yet',
                  message:
                      'Enroll in any published course above to begin tracking subjects and mastery.',
                ),
              )
            else
              AppCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  children: [
                    for (var i = 0; i < controller.enrollments.length; i++) ...[
                      if (i > 0) Divider(color: context.lpColors.border),
                      _EnrollmentHistoryRow(
                        record: controller.enrollments[i],
                        isBusy:
                            controller.actionCourseId ==
                            controller.enrollments[i].courseId,
                        onWithdraw: () => _confirmWithdraw(
                          courseId: controller.enrollments[i].courseId,
                          courseCode: controller.enrollments[i].courseCode,
                          courseTitle: controller.enrollments[i].courseTitle,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _filterLabel(StudentCatalogFilter filter) {
    return switch (filter) {
      StudentCatalogFilter.all => 'All',
      StudentCatalogFilter.enrolled => 'Enrolled',
      StudentCatalogFilter.available => 'Available',
    };
  }
}

class _CatalogCourseCard extends StatelessWidget {
  const _CatalogCourseCard({
    required this.item,
    required this.mastery,
    required this.isBusy,
    required this.onInspect,
    required this.onEnroll,
    required this.onWithdraw,
  });

  final CourseCatalogItem item;
  final CourseMasterySnapshot? mastery;
  final bool isBusy;
  final VoidCallback onInspect;
  final VoidCallback onEnroll;
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;

    return AppCard(
      onTap: onInspect,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.brandSubtle,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.code,
                  style: context.textStyles.labelMedium?.copyWith(
                    color: colors.brand,
                  ),
                ),
              ),
              if (item.isEnrolled)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.successBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Enrolled',
                    style: context.textStyles.labelSmall?.copyWith(
                      color: colors.success,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            item.title,
            style: context.textStyles.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${item.instructorName} · ${item.subjectCount} subject(s)',
            style: context.textStyles.bodySmall,
          ),
          if (item.description != null && item.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              item.description!,
              style: context.textStyles.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          if (mastery != null) ...[
            const SizedBox(height: AppSpacing.sm),
            MasteryBandBadge(
              band: mastery!.masteryBand,
              scorePercentage: mastery!.averageMasteryPercent,
              compact: true,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              OutlinedButton(
                key: ValueKey('catalog_details_${item.courseId}'),
                onPressed: onInspect,
                child: const Text('Details'),
              ),
              if (item.isEnrolled)
                OutlinedButton(
                  key: ValueKey('catalog_withdraw_${item.courseId}'),
                  onPressed: isBusy ? null : onWithdraw,
                  child: Text(isBusy ? 'Working...' : 'Withdraw'),
                )
              else
                FilledButton(
                  key: ValueKey('catalog_enroll_${item.courseId}'),
                  onPressed: isBusy ? null : onEnroll,
                  child: Text(isBusy ? 'Enrolling...' : 'Enroll'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EnrollmentHistoryRow extends StatelessWidget {
  const _EnrollmentHistoryRow({
    required this.record,
    required this.isBusy,
    required this.onWithdraw,
  });

  final CourseEnrollmentRecord record;
  final bool isBusy;
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final dateText = _formatDate(record.updatedAt);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.xs,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 220, maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record.courseCode} · ${record.courseTitle}',
                  style: context.textStyles.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${record.instructorName} · Updated $dateText',
                  style: context.textStyles.bodySmall,
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: record.isActive
                      ? colors.successBackground
                      : colors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  record.isActive ? 'Active' : 'Withdrawn',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: record.isActive
                        ? colors.success
                        : colors.textSecondary,
                  ),
                ),
              ),
              if (record.isActive) ...[
                const SizedBox(width: AppSpacing.sm),
                TextButton(
                  onPressed: isBusy ? null : onWithdraw,
                  child: const Text('Withdraw'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime value) {
    final local = value.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '${local.year}-$month-$day';
  }
}

class _StudentCourseDetailDialog extends StatelessWidget {
  const _StudentCourseDetailDialog({
    required this.controller,
    required this.onEnroll,
    required this.onConfirmWithdraw,
  });

  final StudentCoursesController controller;
  final Future<bool> Function() onEnroll;
  final VoidCallback onConfirmWithdraw;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final item = controller.inspectedCatalogItem;
        if (item == null) return const SizedBox.shrink();
        final detail = controller.selectedDetails;
        final subjects = controller.selectedSubjects;
        final isBusy = controller.actionCourseId == item.courseId;

        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text('${item.code} · ${item.title}'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Instructor: ${item.instructorName}',
                    style: context.textStyles.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (!item.isEnrolled) ...[
                    Text(
                      item.description ??
                          'Enroll in this course to inspect full subjects and track concept mastery.',
                      style: context.textStyles.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const StatusBanner(
                      tone: BannerTone.info,
                      title: 'Enrollment Required for Subjects',
                      message:
                          'Detailed course milestones and subjects are available once you enroll.',
                    ),
                  ] else if (controller.isLoadingDetails) ...[
                    const SizedBox(
                      height: 140,
                      child: LoadingStateView(
                        message: 'Loading course details and subjects...',
                        compact: true,
                      ),
                    ),
                  ] else if (controller.detailsError != null) ...[
                    ErrorStateView(
                      message: controller.detailsError!,
                      onRetry: () => controller.inspectCourse(item),
                    ),
                  ] else if (detail != null) ...[
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        MasteryBandBadge(
                          band: detail.summary.masteryBand,
                          scorePercentage: detail.summary.averageMasteryPercent,
                        ),
                        Chip(
                          label: Text(
                            '${detail.summary.completionPercent.round()}% complete',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      detail.description,
                      style: context.textStyles.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Course Subjects',
                      style: context.textStyles.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    if (subjects.isEmpty)
                      Text(
                        'No subjects have been added to this course yet.',
                        style: context.textStyles.bodySmall,
                      )
                    else
                      for (final subject in subjects)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: colors.surfaceSubtle,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${subject.code} · ${subject.title}',
                                  style: context.textStyles.titleSmall,
                                ),
                                if (subject.description != null &&
                                    subject.description!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    subject.description!,
                                    style: context.textStyles.bodySmall,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            if (item.isEnrolled)
              OutlinedButton(
                onPressed: isBusy ? null : onConfirmWithdraw,
                child: const Text('Withdraw'),
              )
            else
              FilledButton(
                onPressed: isBusy ? null : onEnroll,
                child: Text(isBusy ? 'Enrolling...' : 'Enroll Now'),
              ),
          ],
        );
      },
    );
  }
}
