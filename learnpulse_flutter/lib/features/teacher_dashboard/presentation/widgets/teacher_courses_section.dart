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
import '../../domain/models/teacher_course_overview.dart';

/// Displays teacher-owned courses with invite codes, cohort metrics, and
/// click-to-inspect course overview details.
class TeacherCoursesSection extends StatelessWidget {
  const TeacherCoursesSection({
    super.key,
    required this.courses,
    required this.selectedCourseId,
    required this.onInspectCourse,
    required this.onFilterCourse,
    this.onManageCourses,
  });

  final List<TeacherCourseSummary> courses;
  final String? selectedCourseId;
  final ValueChanged<TeacherCourseSummary> onInspectCourse;
  final ValueChanged<String?> onFilterCourse;
  final VoidCallback? onManageCourses;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Course Overview',
          subtitle: 'Managed courses, cohort progress, and syllabus controls',
          trailing: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (selectedCourseId != null)
                TextButton(
                  onPressed: () => onFilterCourse(null),
                  child: const Text('Show all courses'),
                ),
              if (onManageCourses != null)
                OutlinedButton.icon(
                  key: const ValueKey('teacher_manage_courses_button'),
                  onPressed: onManageCourses,
                  icon: const Icon(Icons.tune_outlined, size: 17),
                  label: const Text('Manage Courses'),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (courses.isEmpty)
          AppCard(
            child: EmptyStateView(
              icon: Icons.library_add_outlined,
              title: 'No managed courses',
              message: 'Courses created or managed by you will appear here.',
              actionLabel: onManageCourses != null ? 'Manage Courses' : null,
              onAction: onManageCourses,
            ),
          )
        else
          ResponsiveGrid(
            desktopColumns: 3,
            tabletColumns: 2,
            mobileColumns: 1,
            children: [
              for (final course in courses)
                _TeacherCourseCard(
                  course: course,
                  isScoped: selectedCourseId == course.courseId,
                  onInspect: () => onInspectCourse(course),
                  onToggleScope: () => onFilterCourse(
                    selectedCourseId == course.courseId
                        ? null
                        : course.courseId,
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _TeacherCourseCard extends StatelessWidget {
  const _TeacherCourseCard({
    required this.course,
    required this.isScoped,
    required this.onInspect,
    required this.onToggleScope,
  });

  final TeacherCourseSummary course;
  final bool isScoped;
  final VoidCallback onInspect;
  final VoidCallback onToggleScope;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final progress = (course.completionPercent / 100).clamp(0.0, 1.0);

    return AppCard(
      onTap: onInspect,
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
                    color: isScoped ? colors.brand : colors.brandSubtle,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    course.code,
                    style: context.textStyles.labelMedium?.copyWith(
                      color: isScoped ? Colors.white : colors.brand,
                    ),
                  ),
                ),
                MasteryBandBadge(
                  band: course.masteryBand,
                  scorePercentage: course.masteryBand == MasteryBand.unassessed
                      ? null
                      : course.averageMasteryPercent,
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
          const SizedBox(height: 4),
          Text(
            course.atRiskRepresentsActiveGaps
                ? '${course.enrolledCount} students · ${course.conceptCount} concepts · ${course.atRiskCount} active gaps'
                : '${course.enrolledCount} students · ${course.conceptCount} concepts · ${course.atRiskCount} at risk',
            style: context.textStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cohort completion', style: context.textStyles.labelMedium),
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
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                Text(
                  course.inviteCode.isNotEmpty
                      ? 'Code: ${course.inviteCode}'
                      : '${course.termLabel} · ${course.subjectCount} subjects',
                  style: context.textStyles.labelSmall,
                ),
                TextButton(
                  onPressed: onToggleScope,
                  child: Text(isScoped ? 'Clear filter' : 'Filter cohort'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
