// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/course_summary.dart';

/// Displays enrolled courses with completion/mastery indicators and drill-down.
class EnrolledCoursesSection extends StatelessWidget {
  const EnrolledCoursesSection({
    super.key,
    required this.courses,
    required this.onInspectCourse,
  });

  final List<EnrolledCourseSummary> courses;
  final ValueChanged<EnrolledCourseSummary> onInspectCourse;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Enrolled Courses',
          subtitle: 'Select a course to inspect concept milestones and details',
        ),
        const SizedBox(height: AppSpacing.md),
        if (courses.isEmpty)
          const AppCard(
            child: EmptyStateView(
              icon: Icons.school_outlined,
              title: 'No enrolled courses',
              message:
                  'Join a course with an instructor invite code to begin tracking mastery.',
            ),
          )
        else
          ResponsiveGrid(
            desktopColumns: 3,
            tabletColumns: 2,
            mobileColumns: 1,
            children: [
              for (final course in courses)
                _CourseCard(
                  course: course,
                  onTap: () => onInspectCourse(course),
                ),
            ],
          ),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({
    required this.course,
    required this.onTap,
  });

  final EnrolledCourseSummary course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final progress = (course.completionPercent / 100).clamp(0.0, 1.0);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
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
                    course.code,
                    style: context.textStyles.labelMedium?.copyWith(
                      color: colors.brand,
                    ),
                  ),
                ),
                MasteryBandBadge(
                  band: course.masteryBand,
                  scorePercentage: course.averageMasteryPercent,
                  compact: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            course.title,
            style: context.textStyles.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            course.instructorName,
            style: context.textStyles.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Course progress',
                style: context.textStyles.labelMedium,
              ),
              Text(
                '${course.completionPercent.round()}%',
                style: context.textStyles.labelMedium?.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: colors.surfaceSubtle,
              color: colors.brand,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${course.masteredConcepts}/${course.totalConcepts} concepts mastered',
                  style: context.textStyles.bodySmall,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: colors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
