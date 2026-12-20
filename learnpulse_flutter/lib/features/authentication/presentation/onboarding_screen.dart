// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../shared/states/status_banner.dart';
import '../../../shared/widgets/app_card.dart';
import 'auth_controller.dart';

/// Mandatory student profile completion gate displayed whenever an authenticated
/// student returns `onboardingComplete == false` from `studentProfile.getCurrentUser()`.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.controller,
    required this.themeController,
    this.onOpenTeacherInvite,
  });

  final AuthController controller;
  final ThemeController themeController;
  final VoidCallback? onOpenTeacherInvite;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _displayNameController;
  late final TextEditingController _institutionController;
  late final TextEditingController _programController;
  late final TextEditingController _yearController;

  @override
  void initState() {
    super.initState();
    final existing = widget.controller.studentProfile;
    _displayNameController = TextEditingController(
      text: existing?.displayName ?? '',
    );
    _institutionController = TextEditingController(
      text: existing?.institution ?? '',
    );
    _programController = TextEditingController(
      text: existing?.program ?? '',
    );
    _yearController = TextEditingController(
      text: existing?.yearOfStudy != null ? '${existing!.yearOfStudy}' : '',
    );
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _institutionController.dispose();
    _programController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final rawYear = _yearController.text.trim();
    final parsedYear = rawYear.isEmpty ? null : int.tryParse(rawYear);

    await widget.controller.completeOnboarding(
      displayName: _displayNameController.text,
      institution: _institutionController.text,
      program: _programController.text,
      yearOfStudy: parsedYear,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isDark = widget.themeController.isDark(context);
    final isMobile = Breakpoints.isMobile(context);

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        return Scaffold(
          backgroundColor: colors.background,
          appBar: AppBar(
            backgroundColor: colors.surface,
            elevation: 0,
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_graph_rounded, color: colors.brand),
                const SizedBox(width: AppSpacing.xs),
                Text('LearnPulse', style: context.textStyles.titleLarge),
              ],
            ),
            actions: [
              IconButton(
                tooltip: isDark
                    ? 'Switch to light theme'
                    : 'Switch to dark theme',
                onPressed: () =>
                    widget.themeController.toggleBrightness(context),
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                ),
              ),
              TextButton.icon(
                key: const ValueKey('onboarding_sign_out_button'),
                onPressed: controller.isBusy ? null : controller.signOut,
                icon: const Icon(Icons.logout, size: 18),
                label: const Text('Sign out'),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(
                  isMobile ? AppSpacing.md : AppSpacing.xl,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: AppCard(
                    padding: EdgeInsets.all(
                      isMobile ? AppSpacing.lg : AppSpacing.xl,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Complete Your Student Profile',
                            style: context.textStyles.headlineMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Finish setting up your academic profile to access courses, assessments, and recovery plans.',
                            style: context.textStyles.bodyMedium,
                          ),
                          if (controller.onboardingError != null) ...[
                            const SizedBox(height: AppSpacing.md),
                            StatusBanner(
                              tone: BannerTone.danger,
                              title: 'Profile submission issue',
                              message: controller.onboardingError!,
                            ),
                          ],
                          const SizedBox(height: AppSpacing.lg),
                          TextFormField(
                            controller: _displayNameController,
                            enabled: !controller.isCompletingOnboarding,
                            decoration: const InputDecoration(
                              labelText: 'Full / Display Name *',
                              hintText: 'e.g., Maya Lin',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Display name is required.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _institutionController,
                            enabled: !controller.isCompletingOnboarding,
                            decoration: const InputDecoration(
                              labelText: 'Institution (optional)',
                              hintText: 'e.g., State University',
                              prefixIcon: Icon(Icons.account_balance_outlined),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _programController,
                            enabled: !controller.isCompletingOnboarding,
                            decoration: const InputDecoration(
                              labelText: 'Academic Program (optional)',
                              hintText: 'e.g., B.S. Computer Science',
                              prefixIcon: Icon(Icons.school_outlined),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextFormField(
                            controller: _yearController,
                            enabled: !controller.isCompletingOnboarding,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Year of Study (optional)',
                              hintText: 'e.g., 2',
                              prefixIcon: Icon(Icons.calendar_today_outlined),
                            ),
                            validator: (value) {
                              final trimmed = value?.trim() ?? '';
                              if (trimmed.isEmpty) return null;
                              final parsed = int.tryParse(trimmed);
                              if (parsed == null || parsed < 1 || parsed > 12) {
                                return 'Enter a valid year between 1 and 12.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          FilledButton.icon(
                            onPressed: controller.isCompletingOnboarding
                                ? null
                                : _submit,
                            icon: controller.isCompletingOnboarding
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.check_circle_outline),
                            label: Text(
                              controller.isCompletingOnboarding
                                  ? 'Saving Profile...'
                                  : 'Complete Profile & Continue',
                            ),
                          ),
                          if (widget.onOpenTeacherInvite != null) ...[
                            const SizedBox(height: AppSpacing.sm),
                            TextButton.icon(
                              key: const ValueKey(
                                'onboarding_open_teacher_invite_button',
                              ),
                              onPressed: controller.isCompletingOnboarding
                                  ? null
                                  : widget.onOpenTeacherInvite,
                              icon: const Icon(
                                Icons.vpn_key_outlined,
                                size: 18,
                              ),
                              label: const Text(
                                'Have a teacher invitation? Accept it instead',
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
