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
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/assessment_models.dart';
import '../controllers/student_assessments_controller.dart';
import '../widgets/student_assessment_results.dart';
import '../widgets/student_assessment_runner.dart';

/// Separate student-facing assessments screen handling discovery, filters,
/// instructions confirmation, timed quiz taking, and post-submission review.
class StudentAssessmentsScreen extends StatefulWidget {
  const StudentAssessmentsScreen({
    super.key,
    required this.controller,
  });

  final StudentAssessmentsController controller;

  @override
  State<StudentAssessmentsScreen> createState() =>
      _StudentAssessmentsScreenState();
}

class _StudentAssessmentsScreenState extends State<StudentAssessmentsScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
    if (widget.controller.status == StudentAssessmentsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant StudentAssessmentsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == StudentAssessmentsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return SingleChildScrollView(
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  isPageTitle: true,
                  title: 'Student Assessments & Quizzes',
                  subtitle:
                      'Check upcoming deadlines, complete quizzes, and review graded feedback',
                  trailing:
                      controller.viewMode == StudentAssessmentsViewMode.list
                      ? OutlinedButton.icon(
                          onPressed:
                              controller.status ==
                                  StudentAssessmentsStatus.loading
                              ? null
                              : controller.load,
                          icon: const Icon(Icons.refresh, size: 18),
                          label: const Text('Refresh'),
                        )
                      : null,
                ),
                if (controller.isDevelopmentFixture &&
                    controller.notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.info,
                    title: 'Development Fixture & Simulated Grading',
                    message: controller.notice!,
                  ),
                ],
                if (controller.actionError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Assessment notice',
                    message: controller.actionError!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  StudentAssessmentsStatus.initial ||
                  StudentAssessmentsStatus.loading => const LoadingStateView(
                    message: 'Loading assessments and attempt history...',
                  ),
                  StudentAssessmentsStatus.error => ErrorStateView(
                    title: 'Unable to load assessments',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  StudentAssessmentsStatus.empty => const EmptyStateView(
                    icon: Icons.quiz_outlined,
                    title: 'No assessments published yet',
                    message:
                        'Assessments published by your instructors will appear here.',
                  ),
                  StudentAssessmentsStatus.loaded => _buildActiveView(
                    context,
                    controller,
                  ),
                },
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActiveView(
    BuildContext context,
    StudentAssessmentsController controller,
  ) {
    return switch (controller.viewMode) {
      StudentAssessmentsViewMode.instructions =>
        StudentAssessmentInstructionsView(controller: controller),
      StudentAssessmentsViewMode.taking => StudentAssessmentRunnerView(
        controller: controller,
      ),
      StudentAssessmentsViewMode.result when controller.activeResult != null =>
        StudentAssessmentResultsView(
          result: controller.activeResult!,
          onBackToList: controller.returnToList,
        ),
      _ => _buildListAndHistory(context, controller),
    };
  }

  Widget _buildListAndHistory(
    BuildContext context,
    StudentAssessmentsController controller,
  ) {
    final isMobile = Breakpoints.isMobile(context);
    final colors = context.lpColors;
    final hasFilters =
        controller.courseFilterId != null ||
        controller.bucketFilter != null ||
        controller.searchQuery.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: isMobile ? double.infinity : 320,
                    child: TextField(
                      controller: _searchController,
                      onChanged: controller.setSearchQuery,
                      decoration: InputDecoration(
                        hintText: 'Search quizzes by title or course...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: controller.searchQuery.isNotEmpty
                            ? IconButton(
                                tooltip: 'Clear search',
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _searchController.clear();
                                  controller.setSearchQuery('');
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: isMobile ? double.infinity : 250,
                    child: DropdownButtonFormField<String?>(
                      key: ValueKey('stu-course-${controller.courseFilterId}'),
                      initialValue: controller.courseFilterId,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Course'),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('All Enrolled Courses'),
                        ),
                        for (final course in controller.courses)
                          DropdownMenuItem<String?>(
                            value: course.courseId,
                            child: Text(
                              '${course.code} — ${course.title}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: controller.setCourseFilter,
                    ),
                  ),
                  if (hasFilters)
                    TextButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        controller.resetFilters();
                      },
                      icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                      label: const Text('Reset Filters'),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: controller.bucketFilter == null,
                    onSelected: (_) => controller.setBucketFilter(null),
                  ),
                  for (final bucket in StudentAssessmentBucket.values)
                    ChoiceChip(
                      label: Text(bucket.label),
                      selected: controller.bucketFilter == bucket,
                      onSelected: (_) => controller.setBucketFilter(bucket),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (controller.assessments.isEmpty)
          EmptyStateView(
            icon: Icons.search_off_outlined,
            title: 'No matching assessments',
            message: 'Adjust your bucket filter, course, or search terms.',
            actionLabel: hasFilters ? 'Reset Filters' : null,
            onAction: hasFilters
                ? () {
                    _searchController.clear();
                    controller.resetFilters();
                  }
                : null,
          )
        else
          ResponsiveGrid(
            desktopColumns: 2,
            tabletColumns: 2,
            mobileColumns: 1,
            spacing: AppSpacing.md,
            children: [
              for (final item in controller.assessments)
                _StudentAssessmentCard(
                  item: item,
                  colors: colors,
                  onOpenInstructions: () => controller.openInstructions(item),
                  onReviewAttempt: item.latestAttempt == null
                      ? null
                      : () => controller.openAttemptReview(item.latestAttempt!),
                ),
            ],
          ),
        if (controller.history.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Assessment History (Simulated Results)',
                  style: context.textStyles.titleLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Review past attempts, earned marks, and question explanations',
                  style: context.textStyles.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                for (var i = 0; i < controller.history.length; i++) ...[
                  _AttemptHistoryRow(
                    attempt: controller.history[i],
                    colors: colors,
                    onReview: () =>
                        controller.openAttemptReview(controller.history[i]),
                  ),
                  if (i < controller.history.length - 1)
                    const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _StudentAssessmentCard extends StatelessWidget {
  const _StudentAssessmentCard({
    required this.item,
    required this.colors,
    required this.onOpenInstructions,
    this.onReviewAttempt,
  });

  final StudentAssessmentSummary item;
  final LearnPulseColors colors;
  final VoidCallback onOpenInstructions;
  final VoidCallback? onReviewAttempt;

  @override
  Widget build(BuildContext context) {
    final badgeStyle = switch (item.bucket) {
      StudentAssessmentBucket.available => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      StudentAssessmentBucket.upcoming => (
        fg: colors.info,
        bg: colors.infoBackground,
      ),
      StudentAssessmentBucket.completed => (
        fg: colors.brand,
        bg: colors.brandSubtle,
      ),
      StudentAssessmentBucket.expired => (
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
    };

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: context.textStyles.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${item.courseCode} • ${item.courseTitle}',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs + 2,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: badgeStyle.bg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: badgeStyle.fg.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  item.bucket.label,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: badgeStyle.fg,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            item.description,
            style: context.textStyles.bodyMedium,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${item.durationMinutes} min • ${item.totalMarks} marks • '
            '${item.questionCount} questions • Due ${_formatDate(item.dueDate)}',
            style: context.textStyles.labelSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: switch (item.bucket) {
              StudentAssessmentBucket.available => FilledButton.icon(
                onPressed: onOpenInstructions,
                icon: const Icon(Icons.play_circle_outline, size: 18),
                label: const Text('Open Instructions & Start'),
              ),
              StudentAssessmentBucket.completed when onReviewAttempt != null =>
                FilledButton.tonalIcon(
                  onPressed: onReviewAttempt,
                  icon: const Icon(Icons.fact_check_outlined, size: 18),
                  label: Text(
                    'Review Results (${item.latestAttempt!.scoreEarned}/${item.latestAttempt!.totalMarks})',
                  ),
                ),
              _ => OutlinedButton.icon(
                onPressed: onOpenInstructions,
                icon: const Icon(Icons.info_outline, size: 18),
                label: Text('View ${item.bucket.label} Details'),
              ),
            },
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = date.toLocal();
    return '${months[local.month - 1]} ${local.day}, ${local.year}';
  }
}

class _AttemptHistoryRow extends StatelessWidget {
  const _AttemptHistoryRow({
    required this.attempt,
    required this.colors,
    required this.onReview,
  });

  final AssessmentAttemptResult attempt;
  final LearnPulseColors colors;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: colors.border),
      ),
      child: Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.sm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attempt.assessmentTitle,
                style: context.textStyles.titleSmall,
              ),
              const SizedBox(height: 2),
              Text(
                '${attempt.courseCode} • ${attempt.scoreEarned}/${attempt.totalMarks} '
                '(${attempt.percentage.toStringAsFixed(0)}%) • Simulated grading',
                style: context.textStyles.bodySmall,
              ),
            ],
          ),
          OutlinedButton.icon(
            onPressed: onReview,
            icon: const Icon(Icons.visibility_outlined, size: 16),
            label: const Text('Review Attempt'),
          ),
        ],
      ),
    );
  }
}
