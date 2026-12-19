// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../domain/models/assessment_models.dart';

/// Displays the four Teacher Assessments KPI cards in a responsive grid.
class TeacherAssessmentsOverviewBar extends StatelessWidget {
  const TeacherAssessmentsOverviewBar({
    super.key,
    required this.metrics,
  });

  final TeacherAssessmentsMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      desktopColumns: 4,
      tabletColumns: 2,
      mobileColumns: 1,
      spacing: AppSpacing.md,
      children: [
        MetricTile(
          label: 'Total Assessments',
          value: '${metrics.totalAssessments}',
          icon: Icons.assignment_outlined,
          trend: MetricTrend.neutral,
          trendLabel: 'Course catalog',
          caption: 'All quizzes & diagnostics',
        ),
        MetricTile(
          label: 'Published',
          value: '${metrics.publishedAssessments}',
          icon: Icons.publish_outlined,
          trend: metrics.publishedAssessments > 0
              ? MetricTrend.up
              : MetricTrend.neutral,
          trendLabel: 'Live for students',
          caption: 'Active or scheduled',
        ),
        MetricTile(
          label: 'Drafts',
          value: '${metrics.draftAssessments}',
          icon: Icons.edit_note_outlined,
          trend: MetricTrend.neutral,
          trendLabel: 'In authoring',
          caption: 'Hidden from learners',
        ),
        MetricTile(
          label: 'Completed',
          value: '${metrics.completedAssessments}',
          icon: Icons.task_alt_outlined,
          trend: MetricTrend.up,
          trendLabel: 'Closed windows',
          caption: 'Finalized assessments',
        ),
      ],
    );
  }
}
