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

/// Milestone 1 & 2 foundation view rendered inside the protected shell for
/// routes whose feature modules will be implemented in Milestones 3 through 8.
class FoundationPlaceholderPage extends StatelessWidget {
  const FoundationPlaceholderPage({
    super.key,
    required this.route,
    required this.onSwitchWorkspace,
    this.accountLabel,
  });

  final AppRoute route;
  final ValueChanged<AppWorkspaceRole> onSwitchWorkspace;
  final String? accountLabel;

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
              title: 'Authenticated Shell Active · ${route.targetMilestone}',
              message:
                  'Signed in${accountLabel != null ? ' as $accountLabel' : ''}. '
                  'Server-side application roles (student/teacher RBAC) and '
                  'profile endpoints are not yet exposed by the backend, so the '
                  'workspace switcher remains a shell preview until Milestone 3+. '
                  'Feature modules for "${route.label}" begin in ${route.targetMilestone}.',
              tone: BannerTone.info,
            ),
            const SizedBox(height: AppSpacing.lg),
            const ResponsiveGrid(
              desktopColumns: 3,
              tabletColumns: 2,
              mobileColumns: 1,
              children: [
                MetricTile(
                  label: 'Authentication',
                  value: 'OTP Live',
                  caption: 'Email OTP & JWT session active',
                  icon: Icons.verified_user_outlined,
                  trendLabel: 'Milestone 2',
                  trend: MetricTrend.up,
                ),
                MetricTile(
                  label: 'Responsive Shell',
                  value: '3 Tiers',
                  caption: 'Desktop, tablet & mobile',
                  icon: Icons.devices_outlined,
                  trendLabel: 'Milestone 1',
                  trend: MetricTrend.up,
                ),
                MetricTile(
                  label: 'Domain APIs',
                  value: 'Pending',
                  caption: 'Profile, courses & mastery needed',
                  icon: Icons.hub_outlined,
                  trendLabel: 'Milestone 3+',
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
