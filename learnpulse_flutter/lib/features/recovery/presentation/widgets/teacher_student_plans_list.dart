// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/mastery_band_badge.dart';
import '../../domain/models/recovery_models.dart';
import '../controllers/teacher_recovery_controller.dart';

/// Filterable list of student recovery plans for instructor monitoring.
class TeacherStudentPlansList extends StatefulWidget {
  const TeacherStudentPlansList({
    super.key,
    required this.controller,
    this.onSelectStudentPlan,
  });

  final TeacherRecoveryController controller;
  final ValueChanged<TeacherStudentRecoverySummary>? onSelectStudentPlan;

  @override
  State<TeacherStudentPlansList> createState() =>
      _TeacherStudentPlansListState();
}

class _TeacherStudentPlansListState extends State<TeacherStudentPlansList> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
  }

  @override
  void didUpdateWidget(covariant TeacherStudentPlansList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller.searchQuery.isEmpty &&
        _searchController.text.isNotEmpty) {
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
    final controller = widget.controller;
    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);
    final hasFilters =
        controller.courseFilterId != null ||
        controller.filter != TeacherRecoveryFilter.all ||
        controller.searchQuery.trim().isNotEmpty;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Student Recovery Queue',
                      style: context.textStyles.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Identify stalled learners, inspect blockers, and select a plan to intervene',
                      style: context.textStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              if (hasFilters)
                TextButton.icon(
                  onPressed: controller.resetFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                  label: const Text('Reset Filters'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 260,
                child: TextField(
                  controller: _searchController,
                  onChanged: controller.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search student or course...',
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
                width: isMobile ? double.infinity : 220,
                child: DropdownButtonFormField<String?>(
                  key: ValueKey('tch-rec-course-${controller.courseFilterId}'),
                  initialValue: controller.courseFilterId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Course'),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Courses'),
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
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final f in TeacherRecoveryFilter.values)
                ChoiceChip(
                  label: Text(f.label),
                  selected: controller.filter == f,
                  onSelected: (_) => controller.setFilter(f),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (controller.studentPlans.isEmpty)
            EmptyStateView(
              icon: Icons.person_search_outlined,
              title: 'No matching recovery plans',
              message:
                  'Adjust your course filter, queue segment, or search text.',
              actionLabel: hasFilters ? 'Reset Filters' : null,
              onAction: hasFilters ? controller.resetFilters : null,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.studentPlans.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final plan = controller.studentPlans[index];
                final isSelected =
                    controller.selectedPlan?.planId == plan.planId;
                return _StudentPlanRow(
                  plan: plan,
                  isSelected: isSelected,
                  colors: colors,
                  onTap: () {
                    controller.selectPlan(plan);
                    widget.onSelectStudentPlan?.call(plan);
                  },
                );
              },
            ),
        ],
      ),
    );
  }
}

class _StudentPlanRow extends StatelessWidget {
  const _StudentPlanRow({
    required this.plan,
    required this.isSelected,
    required this.colors,
    required this.onTap,
  });

  final TeacherStudentRecoverySummary plan;
  final bool isSelected;
  final LearnPulseColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.brandSubtle.withValues(alpha: 0.45)
              : colors.surfaceSubtle,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? colors.brand : colors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: colors.brandSubtle,
                  child: Text(
                    plan.initials,
                    style: context.textStyles.labelMedium?.copyWith(
                      color: colors.brand,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.displayName,
                        style: context.textStyles.titleSmall,
                      ),
                      Text(
                        '${plan.courseCode} • ${plan.courseTitle}',
                        style: context.textStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                MasteryBandBadge(
                  band: plan.masteryBand,
                  scorePercentage: plan.overallMasteryPercent,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _Tag(
                  label:
                      '${plan.completedTasks}/${plan.totalTasks} tasks (${plan.adherencePercent.round()}%)',
                  fg: colors.textSecondary,
                  bg: colors.surface,
                ),
                if (plan.rootBlockersCount > 0)
                  _Tag(
                    label: '${plan.rootBlockersCount} root blocker(s)',
                    fg: colors.warning,
                    bg: colors.warningBackground,
                  ),
                if (plan.isStalled)
                  _Tag(
                    label: 'Stalled >=24h',
                    fg: colors.danger,
                    bg: colors.dangerBackground,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.fg, required this.bg});

  final String label;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: context.textStyles.labelSmall?.copyWith(color: fg),
      ),
    );
  }
}
