// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/routing/app_route.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/section_header.dart';
import '../controllers/student_recovery_controller.dart';
import '../widgets/daily_study_plan_section.dart';
import '../widgets/prerequisite_chain_card.dart';
import '../widgets/recovery_progress_header.dart';

/// Responsive Student Learning Recovery & Personalized Study Plan screen.
class StudentRecoveryScreen extends StatefulWidget {
  const StudentRecoveryScreen({
    super.key,
    required this.controller,
    required this.onNavigate,
  });

  final StudentRecoveryController controller;
  final ValueChanged<AppRoute> onNavigate;

  @override
  State<StudentRecoveryScreen> createState() => _StudentRecoveryScreenState();
}

class _StudentRecoveryScreenState extends State<StudentRecoveryScreen> {
  @override
  void initState() {
    super.initState();
    widget.controller.load(
      silent: widget.controller.status != StudentRecoveryStatus.initial,
    );
  }

  @override
  void didUpdateWidget(covariant StudentRecoveryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      widget.controller.load(
        silent: widget.controller.status != StudentRecoveryStatus.initial,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        final plan = controller.plan;

        return SingleChildScrollView(
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  isPageTitle: true,
                  title: 'Learning Recovery & Study Plan',
                  subtitle:
                      'Prerequisite-ordered remediation roadmap, daily targets, and targeted practice',
                  trailing: OutlinedButton.icon(
                    onPressed:
                        controller.status == StudentRecoveryStatus.loading
                        ? null
                        : controller.load,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Refresh'),
                  ),
                ),
                if (plan != null &&
                    plan.isDevelopmentFixture &&
                    plan.notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.info,
                    title: 'Development Fixture & Simulated Recovery Plan',
                    message: plan.notice!,
                  ),
                ],
                if (controller.actionFeedback != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.success,
                    title: 'Study plan updated',
                    message: controller.actionFeedback!,
                  ),
                ],
                if (controller.actionError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Unable to update recovery plan',
                    message: controller.actionError!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  StudentRecoveryStatus.initial ||
                  StudentRecoveryStatus.loading => const LoadingStateView(
                    message:
                        'Loading prerequisite gaps and personalized study plan...',
                  ),
                  StudentRecoveryStatus.error => ErrorStateView(
                    title: 'Unable to load recovery plan',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  StudentRecoveryStatus.empty => EmptyStateView(
                    icon: Icons.verified_outlined,
                    title: 'No active recovery plan needed',
                    message:
                        'Complete an assessment or check back once mastery checkpoints identify weak concepts.',
                    actionLabel: 'View Assessments',
                    onAction: () =>
                        widget.onNavigate(AppRoute.studentAssessments),
                  ),
                  StudentRecoveryStatus.loaded when plan == null =>
                    EmptyStateView(
                      icon: Icons.verified_outlined,
                      title: 'No active recovery plan needed',
                      message:
                          'Complete an assessment or check back once mastery checkpoints identify weak concepts.',
                      actionLabel: 'View Assessments',
                      onAction: () =>
                          widget.onNavigate(AppRoute.studentAssessments),
                    ),
                  StudentRecoveryStatus.loaded => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      RecoveryProgressHeader(
                        plan: plan!,
                        isUpdating: controller.isUpdating,
                        onChangeBudget: controller.setDailyBudget,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ResponsiveLayout(
                        desktop: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: DailyStudyPlanSection(
                                controller: controller,
                                onNavigate: widget.onNavigate,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(
                              flex: 5,
                              child: PrerequisiteChainCard(
                                nodes: plan.prerequisiteNodes,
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

  Widget _buildStacked(StudentRecoveryController controller) {
    final plan = controller.plan!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DailyStudyPlanSection(
          controller: controller,
          onNavigate: widget.onNavigate,
        ),
        const SizedBox(height: AppSpacing.lg),
        PrerequisiteChainCard(nodes: plan.prerequisiteNodes),
      ],
    );
  }
}
