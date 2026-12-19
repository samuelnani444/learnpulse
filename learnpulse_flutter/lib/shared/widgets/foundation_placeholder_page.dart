// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/responsive/responsive_layout.dart';
import '../../core/routing/app_route.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../states/status_banner.dart';
import 'app_card.dart';
import 'mastery_band_badge.dart';
import 'metric_tile.dart';
import 'section_header.dart';

/// Milestone 1 foundation view rendered for routes whose feature modules will
/// be implemented in Milestones 2 through 8.
class FoundationPlaceholderPage extends StatelessWidget {
  const FoundationPlaceholderPage({
    super.key,
    required this.route,
    required this.onSwitchWorkspace,
  });

  final AppRoute route;
  final ValueChanged<AppWorkspaceRole> onSwitchWorkspace;

  @override
  Widget build(BuildContext context) {
    final otherRole = route.role == AppWorkspaceRole.student
        ? AppWorkspaceRole.teacher
        : AppWorkspaceRole.student;
    final otherRoleLabel = otherRole == AppWorkspaceRole.student
        ? 'Student'
        : 'Teacher';

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: route.label,
              subtitle: route.subtitle,
              isPageTitle: true,
              trailing: OutlinedButton.icon(
                onPressed: () => onSwitchWorkspace(otherRole),
                icon: Icon(
                  otherRole == AppWorkspaceRole.student
                      ? Icons.school_outlined
                      : Icons.co_present_outlined,
                  size: 18,
                ),
                label: Text('Preview $otherRoleLabel Shell'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            StatusBanner(
              title: 'Foundation Shell Active · ${route.targetMilestone}',
              message:
                  'Milestone 1 establishes the LearnPulse design system, '
                  'responsive navigation shell, and route architecture. '
                  'Feature data and backend RPC integrations for "${route.label}" '
                  'will be built in ${route.targetMilestone}.',
              tone: BannerTone.info,
            ),
            const SizedBox(height: AppSpacing.lg),
            const ResponsiveGrid(
              desktopColumns: 3,
              tabletColumns: 2,
              mobileColumns: 1,
              children: [
                MetricTile(
                  label: 'Design System',
                  value: 'Ready',
                  caption: 'Light & dark themes active',
                  icon: Icons.palette_outlined,
                  trendLabel: 'Tokens',
                  trend: MetricTrend.up,
                ),
                MetricTile(
                  label: 'Responsive Shell',
                  value: '3 Tiers',
                  caption: 'Desktop, tablet & mobile',
                  icon: Icons.devices_outlined,
                  trendLabel: 'Adaptive',
                  trend: MetricTrend.up,
                ),
                MetricTile(
                  label: 'Backend RPC Status',
                  value: 'Auth Only',
                  caption: 'Email OTP & JWT endpoints ready',
                  icon: Icons.hub_outlined,
                  trendLabel: 'Milestone 2',
                  trend: MetricTrend.neutral,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              title: 'Accessible Mastery Scale Tokens',
              subtitle:
                  'Every mastery state pairs semantic color, icon, and text label.',
              child: const Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  MasteryBandBadge(band: MasteryBand.unassessed),
                  MasteryBandBadge(
                    band: MasteryBand.critical,
                    scorePercentage: 32,
                  ),
                  MasteryBandBadge(
                    band: MasteryBand.developing,
                    scorePercentage: 54,
                  ),
                  MasteryBandBadge(
                    band: MasteryBand.proficient,
                    scorePercentage: 76,
                  ),
                  MasteryBandBadge(
                    band: MasteryBand.mastered,
                    scorePercentage: 91,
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
