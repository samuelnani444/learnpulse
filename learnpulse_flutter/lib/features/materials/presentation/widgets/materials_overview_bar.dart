// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../domain/models/material_document.dart';

/// Displays the four Teacher Materials overview KPI cards in a responsive grid.
class MaterialsOverviewBar extends StatelessWidget {
  const MaterialsOverviewBar({
    super.key,
    required this.metrics,
  });

  final MaterialsOverviewMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      desktopColumns: 4,
      tabletColumns: 2,
      mobileColumns: 1,
      spacing: AppSpacing.md,
      children: [
        MetricTile(
          label: 'Total Documents',
          value: '${metrics.totalDocuments}',
          icon: Icons.description_outlined,
          trend: MetricTrend.neutral,
          trendLabel: 'Course PDFs',
          caption: 'Across enrolled subjects',
        ),
        MetricTile(
          label: 'Processed',
          value: '${metrics.processedDocuments}',
          icon: Icons.check_circle_outline,
          trend: metrics.processedDocuments > 0
              ? MetricTrend.up
              : MetricTrend.neutral,
          trendLabel: 'Extraction ready',
          caption: 'Approved or extracted',
        ),
        MetricTile(
          label: 'Processing',
          value: '${metrics.processingDocuments}',
          icon: Icons.sync_outlined,
          trend: MetricTrend.neutral,
          trendLabel: metrics.processingDocuments > 0 ? 'In pipeline' : 'Idle',
          caption: 'Stages 1–6 active',
        ),
        MetricTile(
          label: 'Review Required',
          value: '${metrics.reviewRequiredDocuments}',
          icon: Icons.rate_review_outlined,
          trend: metrics.reviewRequiredDocuments > 0
              ? MetricTrend.down
              : MetricTrend.up,
          trendLabel: metrics.reviewRequiredDocuments > 0
              ? 'Needs teacher sign-off'
              : 'All reviewed',
          caption: 'Draft concepts pending',
        ),
      ],
    );
  }
}
