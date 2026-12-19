// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/section_header.dart';
import '../controllers/teacher_recovery_controller.dart';
import '../widgets/teacher_intervention_panel.dart';
import '../widgets/teacher_recovery_overview_bar.dart';
import '../widgets/teacher_student_plans_list.dart';

/// Responsive Teacher Recovery Monitoring & Intervention workspace.
class TeacherRecoveryScreen extends StatefulWidget {
  const TeacherRecoveryScreen({
    super.key,
    required this.controller,
  });

  final TeacherRecoveryController controller;

  @override
  State<TeacherRecoveryScreen> createState() => _TeacherRecoveryScreenState();
}

class _TeacherRecoveryScreenState extends State<TeacherRecoveryScreen> {
  final GlobalKey _interventionPanelKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    widget.controller.load(
      silent: widget.controller.status != TeacherRecoveryStatus.initial,
    );
  }

  @override
  void didUpdateWidget(covariant TeacherRecoveryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      widget.controller.load(
        silent: widget.controller.status != TeacherRecoveryStatus.initial,
      );
    }
  }

  void _scrollToPanelIfStacked() {
    if (_interventionPanelKey.currentContext == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _interventionPanelKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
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
                  title: 'Recovery Monitoring & Interventions',
                  subtitle:
                      'Monitor student recovery adherence, unblock prerequisite gaps, and assign targeted tasks',
                  trailing: OutlinedButton.icon(
                    onPressed:
                        controller.status == TeacherRecoveryStatus.loading
                        ? null
                        : controller.load,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Refresh'),
                  ),
                ),
                if (controller.isDevelopmentFixture &&
                    controller.notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.info,
                    title: 'Development Fixture & Simulated Interventions',
                    message: controller.notice!,
                  ),
                ],
                if (controller.actionFeedback != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.success,
                    title: 'Intervention saved',
                    message: controller.actionFeedback!,
                  ),
                ],
                if (controller.actionError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Action unavailable',
                    message: controller.actionError!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  TeacherRecoveryStatus.initial ||
                  TeacherRecoveryStatus.loading => const LoadingStateView(
                    message: 'Loading cohort recovery plans...',
                  ),
                  TeacherRecoveryStatus.error => ErrorStateView(
                    title: 'Unable to load recovery monitoring',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  TeacherRecoveryStatus.empty => const EmptyStateView(
                    icon: Icons.healing_outlined,
                    title: 'No active student recovery plans',
                    message:
                        'Students with developing or critical mastery gaps will appear here automatically.',
                  ),
                  TeacherRecoveryStatus.loaded => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TeacherRecoveryOverviewBar(metrics: controller.metrics),
                      const SizedBox(height: AppSpacing.lg),
                      ResponsiveLayout(
                        desktop: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: TeacherStudentPlansList(
                                controller: controller,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(
                              flex: 5,
                              child: TeacherInterventionPanel(
                                controller: controller,
                              ),
                            ),
                          ],
                        ),
                        tablet: _buildStacked(controller),
                        mobile: _buildStacked(controller),
                      ),
                    ],
                  ),
                },
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStacked(TeacherRecoveryController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TeacherStudentPlansList(
          controller: controller,
          onSelectStudentPlan: (_) => _scrollToPanelIfStacked(),
        ),
        const SizedBox(height: AppSpacing.lg),
        KeyedSubtree(
          key: _interventionPanelKey,
          child: TeacherInterventionPanel(controller: controller),
        ),
      ],
    );
  }
}
