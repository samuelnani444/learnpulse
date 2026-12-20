// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../shared/states/loading_state_view.dart';
import '../../../shared/states/status_banner.dart';
import '../../../shared/widgets/app_card.dart';
import 'auth_controller.dart';

/// Responsive authentication experience supporting Email OTP login, code
/// verification, and new-account registration.
class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.controller,
    required this.themeController,
    this.onPreviewWithoutBackend,
    this.onOpenTeacherInvite,
    this.noticeMessage,
  });

  final AuthController controller;
  final ThemeController themeController;
  final VoidCallback? onPreviewWithoutBackend;
  final VoidCallback? onOpenTeacherInvite;
  final String? noticeMessage;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailFormKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _registrationFormKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  late final TextEditingController _otpController;
  late final TextEditingController _passwordController;

  bool _acceptedTerms = false;
  bool _obscurePassword = true;
  AuthStep? _lastStep;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(
      text: widget.controller.pendingEmail ?? '',
    );
    _otpController = TextEditingController();
    _passwordController = TextEditingController();
    _lastStep = widget.controller.step;
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant AuthScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      _lastStep = widget.controller.step;
      widget.controller.addListener(_onControllerChanged);
    }
  }

  void _onControllerChanged() {
    final currentStep = widget.controller.step;
    if (_lastStep != currentStep) {
      if (currentStep == AuthStep.verifyOtp) {
        _otpController.clear();
      } else if (currentStep == AuthStep.completeRegistration) {
        _acceptedTerms = false;
        _passwordController.clear();
      } else if (currentStep == AuthStep.enterEmail) {
        _otpController.clear();
        _passwordController.clear();
        _acceptedTerms = false;
      }
      _lastStep = currentStep;
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    _emailController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitEmail() async {
    if (!(_emailFormKey.currentState?.validate() ?? false)) return;
    await widget.controller.requestOtp(_emailController.text);
  }

  Future<void> _submitOtp() async {
    if (!(_otpFormKey.currentState?.validate() ?? false)) return;
    await widget.controller.verifyOtp(_otpController.text);
  }

  Future<void> _submitRegistration() async {
    if (!(_registrationFormKey.currentState?.validate() ?? false)) return;
    await widget.controller.completeRegistration(
      acceptedTerms: _acceptedTerms,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isDesktop = Breakpoints.isDesktop(context);

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final authCard = Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(
              Breakpoints.isMobile(context) ? AppSpacing.md : AppSpacing.xl,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isDesktop) ...[
                    const _CompactAuthHeader(),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  AppCard(
                    padding: EdgeInsets.all(
                      Breakpoints.isMobile(context)
                          ? AppSpacing.lg
                          : AppSpacing.xl,
                    ),
                    child: _buildStepBody(context),
                  ),
                ],
              ),
            ),
          ),
        );

        return Scaffold(
          backgroundColor: colors.background,
          body: Stack(
            children: [
              if (isDesktop)
                Row(
                  children: [
                    const Expanded(flex: 5, child: _DesktopBrandPanel()),
                    Expanded(flex: 7, child: authCard),
                  ],
                )
              else
                authCard,
              Positioned(
                top: AppSpacing.md,
                right: AppSpacing.md,
                child: SafeArea(
                  child: _ThemeToggleButton(
                    themeController: widget.themeController,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStepBody(BuildContext context) {
    final controller = widget.controller;

    if (controller.step == AuthStep.restoring) {
      return const LoadingStateView(
        message: 'Restoring your LearnPulse session...',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (controller.errorMessage != null) ...[
          StatusBanner(
            message: controller.errorMessage!,
            tone: BannerTone.danger,
          ),
          const SizedBox(height: AppSpacing.md),
        ] else if (widget.noticeMessage != null) ...[
          StatusBanner(
            message: widget.noticeMessage!,
            tone: BannerTone.success,
          ),
          const SizedBox(height: AppSpacing.md),
        ] else if (controller.statusMessage != null) ...[
          StatusBanner(
            message: controller.statusMessage!,
            tone: BannerTone.info,
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        switch (controller.step) {
          AuthStep.enterEmail => _buildEmailForm(context),
          AuthStep.verifyOtp => _buildOtpForm(context),
          AuthStep.completeRegistration => _buildRegistrationForm(context),
          AuthStep.restoring ||
          AuthStep.authenticated => const LoadingStateView(
            message: 'Loading workspace...',
          ),
        },
      ],
    );
  }

  Widget _buildEmailForm(BuildContext context) {
    final controller = widget.controller;

    return Form(
      key: _emailFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Sign in to LearnPulse',
            style: context.textStyles.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Enter your email address to receive a one-time sign-in code. '
            'New users can create an account in the next step.',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            key: const ValueKey('auth_email_field'),
            controller: _emailController,
            enabled: !controller.isBusy,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            textInputAction: TextInputAction.done,
            validator: AuthController.validateEmail,
            onFieldSubmitted: (_) => _submitEmail(),
            decoration: const InputDecoration(
              labelText: 'Email address',
              hintText: 'you@institution.edu',
              prefixIcon: Icon(Icons.mail_outline),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            key: const ValueKey('auth_request_otp_button'),
            onPressed: controller.isBusy ? null : _submitEmail,
            child: controller.isBusy
                ? const _ButtonLoadingContent(label: 'Sending code...')
                : const Text('Continue with Email'),
          ),
          if (widget.onOpenTeacherInvite != null) ...[
            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.lpColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: context.lpColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.school_outlined,
                        size: 18,
                        color: context.lpColors.brand,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          'Faculty & Instructors',
                          style: context.textStyles.titleSmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Already invited to LearnPulse? Sign in with your invited email and accept your invitation to access the Teacher Dashboard.',
                    style: context.textStyles.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    key: const ValueKey('auth_open_teacher_invite_button'),
                    onPressed: controller.isBusy
                        ? null
                        : widget.onOpenTeacherInvite,
                    icon: const Icon(Icons.vpn_key_outlined, size: 18),
                    label: const Text('Teacher? Accept an Invitation'),
                  ),
                ],
              ),
            ),
          ],
          if (widget.onPreviewWithoutBackend != null) ...[
            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              key: const ValueKey('auth_demo_preview_button'),
              onPressed: controller.isBusy
                  ? null
                  : widget.onPreviewWithoutBackend,
              icon: const Icon(Icons.visibility_outlined, size: 18),
              label: const Text('Preview Student & Teacher UI (Offline Demo)'),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Demo mode uses temporary mock fixtures only and does not authenticate against a backend.',
              style: context.textStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOtpForm(BuildContext context) {
    final controller = widget.controller;
    final colors = context.lpColors;
    final email = controller.pendingEmail ?? '';

    return Form(
      key: _otpFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Check your email', style: context.textStyles.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Enter the one-time verification code sent to $email.',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            key: const ValueKey('auth_otp_field'),
            controller: _otpController,
            enabled: !controller.isBusy,
            keyboardType: TextInputType.text,
            autofillHints: const [AutofillHints.oneTimeCode],
            textInputAction: TextInputAction.done,
            validator: AuthController.validateOtpCode,
            onFieldSubmitted: (_) => _submitOtp(),
            style: AppTypography.monoMetric(
              colors,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(
              labelText: 'Verification code',
              hintText: 'Enter code from email',
              prefixIcon: Icon(Icons.password_outlined),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            key: const ValueKey('auth_verify_otp_button'),
            onPressed: controller.isBusy ? null : _submitOtp,
            child: controller.isBusy
                ? const _ButtonLoadingContent(label: 'Verifying...')
                : const Text('Verify & Continue'),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              TextButton(
                key: const ValueKey('auth_resend_otp_button'),
                onPressed: controller.canResendCode
                    ? () => controller.resendOtp()
                    : null,
                child: Text(
                  controller.resendCooldownSeconds > 0
                      ? 'Resend code in ${controller.resendCooldownSeconds}s'
                      : 'Resend code',
                ),
              ),
              TextButton(
                key: const ValueKey('auth_change_email_button'),
                onPressed: controller.isBusy ? null : controller.changeEmail,
                child: const Text('Use another email'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRegistrationForm(BuildContext context) {
    final controller = widget.controller;
    final email = controller.pendingEmail ?? '';

    return Form(
      key: _registrationFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Create your account', style: context.textStyles.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'No existing account was found for $email. Confirm below to finish '
            'registering with LearnPulse.',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (controller.allowRegistrationPassword) ...[
            TextFormField(
              key: const ValueKey('auth_registration_password_field'),
              controller: _passwordController,
              enabled: !controller.isBusy,
              obscureText: _obscurePassword,
              autofillHints: const [AutofillHints.newPassword],
              decoration: InputDecoration(
                labelText: 'Optional password',
                hintText: 'Leave blank for passwordless OTP only',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          CheckboxListTile(
            key: const ValueKey('auth_terms_checkbox'),
            value: _acceptedTerms,
            onChanged: controller.isBusy
                ? null
                : (value) {
                    setState(() => _acceptedTerms = value ?? false);
                  },
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(
              'I agree to the LearnPulse Terms of Service and Privacy Notice.',
              style: context.textStyles.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            key: const ValueKey('auth_finish_registration_button'),
            onPressed: controller.isBusy ? null : _submitRegistration,
            child: controller.isBusy
                ? const _ButtonLoadingContent(label: 'Creating account...')
                : const Text('Create Account'),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(
            key: const ValueKey('auth_registration_back_button'),
            onPressed: controller.isBusy ? null : controller.changeEmail,
            child: const Text('Cancel and use another email'),
          ),
        ],
      ),
    );
  }
}

class _ButtonLoadingContent extends StatelessWidget {
  const _ButtonLoadingContent({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(label),
      ],
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton({required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final isDark = themeController.isDark(context);
    return IconButton.outlined(
      onPressed: () => themeController.toggleBrightness(context),
      tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
      ),
    );
  }
}

class _CompactAuthHeader extends StatelessWidget {
  const _CompactAuthHeader();

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: colors.brand,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: const Icon(
            Icons.auto_graph_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LearnPulse',
                style: context.textStyles.titleLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Learning Intelligence & Recovery',
                style: context.textStyles.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DesktopBrandPanel extends StatelessWidget {
  const _DesktopBrandPanel();

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(right: BorderSide(color: colors.border)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - AppSpacing.xxl * 2).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: colors.brand,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                            ),
                            child: const Icon(
                              Icons.auto_graph_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              'LearnPulse',
                              style: context.textStyles.headlineSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'Mastery-first learning intelligence for students and teachers.',
                        style: context.textStyles.displaySmall,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Sign in with a verified one-time email code to access '
                        'assessments, concept mastery analytics, and guided recovery plans.',
                        style: context.textStyles.bodyLarge?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const _FeatureBullet(
                        icon: Icons.verified_user_outlined,
                        title: 'Passwordless Email OTP',
                        description:
                            'Verified one-time codes backed by Serverpod session management.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const _FeatureBullet(
                        icon: Icons.insights_outlined,
                        title: 'Deterministic Mastery Tracking',
                        description:
                            'Server-graded assessments paired with transparent mastery trends.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const _FeatureBullet(
                        icon: Icons.route_outlined,
                        title: 'Prerequisite-Aware Recovery',
                        description:
                            'Targeted study plans ordered around foundational concept gaps.',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FeatureBullet extends StatelessWidget {
  const _FeatureBullet({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: colors.brandSubtle,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Icon(icon, size: 18, color: colors.brand),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textStyles.titleMedium),
              const SizedBox(height: 2),
              Text(description, style: context.textStyles.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
