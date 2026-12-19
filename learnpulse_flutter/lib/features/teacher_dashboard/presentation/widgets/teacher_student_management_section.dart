// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/teacher_student_record.dart';

/// Searchable and risk-filterable student management roster with drill-down.
class TeacherStudentManagementSection extends StatefulWidget {
  const TeacherStudentManagementSection({
    super.key,
    required this.students,
    required this.searchQuery,
    required this.riskFilter,
    required this.isFiltering,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onInspectStudent,
    this.hasMoreStudents = false,
    this.isLoadingMoreStudents = false,
    this.paginationError,
    this.onLoadMoreStudents,
  });

  final List<TeacherStudentSummary> students;
  final String searchQuery;
  final StudentRiskFilter riskFilter;
  final bool isFiltering;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<StudentRiskFilter> onFilterChanged;
  final ValueChanged<TeacherStudentSummary> onInspectStudent;
  final bool hasMoreStudents;
  final bool isLoadingMoreStudents;
  final String? paginationError;
  final VoidCallback? onLoadMoreStudents;

  @override
  State<TeacherStudentManagementSection> createState() =>
      _TeacherStudentManagementSectionState();
}

class _TeacherStudentManagementSectionState
    extends State<TeacherStudentManagementSection> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant TeacherStudentManagementSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != _searchController.text &&
        widget.searchQuery.isEmpty) {
      _searchController.clear();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);

    return AppCard(
      title: 'Student Management & Performance Roster',
      subtitle:
          'Monitor mastery progress, identify at-risk learners, and inspect concept scores',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 280,
                child: TextField(
                  key: const ValueKey('teacher_student_search_field'),
                  controller: _searchController,
                  onChanged: widget.onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search student name, program, or course',
                    prefixIcon: const Icon(Icons.search, size: 19),
                    suffixIcon: widget.searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              widget.onSearchChanged('');
                            },
                            icon: const Icon(Icons.clear, size: 18),
                            tooltip: 'Clear search',
                          )
                        : null,
                  ),
                ),
              ),
              for (final filter in StudentRiskFilter.values)
                ChoiceChip(
                  key: ValueKey('teacher_filter_${filter.name}'),
                  label: Text(_filterLabel(filter)),
                  selected: widget.riskFilter == filter,
                  onSelected: (_) => widget.onFilterChanged(filter),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (widget.isFiltering)
            const Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          if (widget.students.isEmpty)
            EmptyStateView(
              icon: Icons.person_search_outlined,
              title: 'No matching students',
              message:
                  'Adjust the search query or risk filter to view enrolled students.',
              actionLabel:
                  widget.searchQuery.isNotEmpty ||
                      widget.riskFilter != StudentRiskFilter.all
                  ? 'Reset filters'
                  : null,
              onAction: () {
                _searchController.clear();
                widget.onSearchChanged('');
                widget.onFilterChanged(StudentRiskFilter.all);
              },
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < widget.students.length; i++) ...[
                  if (i > 0) Divider(color: colors.border),
                  _StudentRosterRow(
                    student: widget.students[i],
                    onInspect: () =>
                        widget.onInspectStudent(widget.students[i]),
                  ),
                ],
                if (widget.paginationError != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    widget.paginationError!,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: colors.danger,
                    ),
                  ),
                ],
                if (widget.hasMoreStudents &&
                    widget.onLoadMoreStudents != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      key: const ValueKey('teacher_load_more_students_button'),
                      onPressed: widget.isLoadingMoreStudents
                          ? null
                          : widget.onLoadMoreStudents,
                      icon: widget.isLoadingMoreStudents
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.expand_more, size: 18),
                      label: Text(
                        widget.isLoadingMoreStudents
                            ? 'Loading more students...'
                            : 'Load more students',
                      ),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }

  String _filterLabel(StudentRiskFilter filter) {
    return switch (filter) {
      StudentRiskFilter.all => 'All Students',
      StudentRiskFilter.atRisk => 'At Risk',
      StudentRiskFilter.developing => 'Developing',
      StudentRiskFilter.onTrack => 'On Track',
    };
  }
}

class _StudentRosterRow extends StatelessWidget {
  const _StudentRosterRow({
    required this.student,
    required this.onInspect,
  });

  final TeacherStudentSummary student;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final deltaSign = student.masteryDeltaPercent >= 0 ? '+' : '';
    final deltaColor = student.masteryDeltaPercent < 0
        ? colors.danger
        : colors.success;

    return InkWell(
      onTap: onInspect,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.xxs,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: colors.brandSubtle,
              child: Text(
                student.initials,
                style: context.textStyles.labelLarge?.copyWith(
                  color: colors.brand,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xxs,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                student.displayName,
                                style: context.textStyles.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (student.needsAttention) ...[
                              const SizedBox(width: 6),
                              Icon(
                                Icons.warning_amber_rounded,
                                size: 16,
                                color: colors.danger,
                              ),
                            ],
                          ],
                        ),
                        MasteryBandBadge(
                          band: student.masteryBand,
                          scorePercentage:
                              !student.isMasteryAssessed ||
                                  student.masteryBand == MasteryBand.unassessed
                              ? null
                              : student.overallMasteryPercent,
                          compact: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    student.academicSummary.isNotEmpty
                        ? '${student.courseCode} · ${student.academicSummary}'
                        : student.courseCode,
                    style: context.textStyles.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: AppSpacing.md,
                      runSpacing: AppSpacing.xxs,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: 2,
                          children: [
                            Text(
                              'Recovery ${student.completionPercent.round()}%',
                              style: context.textStyles.bodySmall,
                            ),
                            Text(
                              student.hasImprovementDelta
                                  ? '$deltaSign${student.masteryDeltaPercent.toStringAsFixed(1)}% trend'
                                  : 'No delta yet',
                              style: context.textStyles.labelSmall?.copyWith(
                                color: student.hasImprovementDelta
                                    ? deltaColor
                                    : colors.textMuted,
                              ),
                            ),
                            Text(
                              '${student.activeRecoveryTasks} active gaps',
                              style: context.textStyles.bodySmall,
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: onInspect,
                          icon: const Icon(Icons.visibility_outlined, size: 16),
                          label: const Text('Inspect'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
