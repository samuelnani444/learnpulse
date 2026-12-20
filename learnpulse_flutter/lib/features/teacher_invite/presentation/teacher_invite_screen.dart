// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../shared/states/status_banner.dart';
import '../../../shared/widgets/app_card.dart';
import 'teacher_invite_controller.dart';

/// Responsive screen for accepting a single-use, email-bound teacher invitation
/// via manual token entry only (no URL query-token parsing).
///
/// The backend enforces authentication (`requireLogin`), verified email match,
/// single-use consumption, expiration, revocation, and atomic role elevation.
class TeacherInviteScreen extends StatefulWidget {
  const TeacherInviteScreen({
    super.key,
    required this.controller,
    required this.themeController,
    required this.isAuthenticated,
    this.signedInEmail,
    required this.onBack,
    this.onRequestSignIn,
    this.onReauthenticate,
    this.onContinueToDashboard,
    this.onSignOut,
  });

  final TeacherInviteController controller;
  final ThemeController themeController;
  final bool isAuthenticated;
  final String? signedInEmail;
  final VoidCallback onBack;
  final VoidCallback? onRequestSignIn;
  final VoidCallback? onReauthenticate;
  final VoidCallback? onContinueToDashboard;
  final VoidCallback? onSignOut;

  @override
  State<TeacherInviteScreen> createState() => _TeacherInviteScreenState();
}

class _TeacherInviteScreenState extends State<TeacherInviteScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _tokenController;
  bool _obscureToken = true;

  @override
  void initState() {
    super.initState();
    _tokenController = TextEditingController();
  }

  @override
  void dispose() {
    _tokenController.clear();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!widget.isAuthenticated) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final token = _tokenController.text;
    final accepted = await widget.controller.acceptInvite(token);
    if (accepted && mounted) {
      // Clear the raw token from the field immediately after acceptance.
      _tokenController.clear();
    }
  }

  void _handleBack() {
    _tokenController.clear();
    widget.controller.reset();
    widget.onBack();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isDark = widget.themeController.isDark(context);
    final isMobile = Breakpoints.isMobile(context);

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return Scaffold(
          backgroundColor: colors.background,
          appBar: AppBar(
            backgroundColor: colors.surface,
            elevation: 0,
            leading: IconButton(
              key: const ValueKey('teacher_invite_back_button'),
              tooltip: 'Back',
              onPressed: controller.isSubmitting ? null : _handleBack,
              icon: const Icon(Icons.arrow_back),
            ),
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
              if (widget.isAuthenticated && widget.onSignOut != null)
                TextButton.icon(
                  key: const ValueKey('teacher_invite_sign_out_button'),
                  onPressed: controller.isSubmitting ? null : widget.onSignOut,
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
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: AppCard(
                    padding: EdgeInsets.all(
                      isMobile ? AppSpacing.lg : AppSpacing.xl,
                    ),
                    child: _buildBody(context),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context) {
    final controller = widget.controller;

    if (controller.status == TeacherInviteFlowStatus.accepted) {
      return _buildAcceptedState(context);
    }

    if (!widget.isAuthenticated) {
      return _buildSignInRequiredState(context);
    }

    return _buildTokenEntryForm(context);
  }

  Widget _buildSignInRequiredState(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Accept Teacher Invitation',
          style: context.textStyles.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Teacher invitations are single-use and bound to your invited email address. '
          'Sign in with Email OTP using that exact email address first, then enter your invitation token.',
          style: context.textStyles.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        const StatusBanner(
          tone: BannerTone.info,
          title: 'Step 1 of 2: Verify your email',
          message:
              'Complete one-time email verification before redeeming your teacher invitation token.',
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton.icon(
          key: const ValueKey('teacher_invite_sign_in_button'),
          onPressed: widget.onRequestSignIn ?? _handleBack,
          icon: const Icon(Icons.mail_outline),
          label: const Text('Sign in with Email OTP'),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextButton(
          onPressed: _handleBack,
          child: const Text('Back to Sign In'),
        ),
      ],
    );
  }

  Widget _buildTokenEntryForm(BuildContext context) {
    final controller = widget.controller;
    final email = widget.signedInEmail?.trim();

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Accept Teacher Invitation',
            style: context.textStyles.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            email != null && email.isNotEmpty
                ? 'Signed in as $email. Enter the single-use invitation token issued for this email address.'
                : 'Enter the single-use teacher invitation token bound to your signed-in email address.',
            style: context.textStyles.bodyMedium,
          ),
          if (controller.errorMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            StatusBanner(
              tone: BannerTone.danger,
              title: 'Unable to accept invitation',
              message: controller.errorMessage!,
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            key: const ValueKey('teacher_invite_token_field'),
            controller: _tokenController,
            enabled: !controller.isSubmitting,
            obscureText: _obscureToken,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: const [],
            textInputAction: TextInputAction.done,
            validator: TeacherInviteController.validateToken,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Invitation token',
              hintText: 'Paste single-use token',
              prefixIcon: const Icon(Icons.vpn_key_outlined),
              suffixIcon: IconButton(
                key: const ValueKey('teacher_invite_toggle_visibility'),
                tooltip: _obscureToken ? 'Show token' : 'Hide token',
                onPressed: () => setState(() => _obscureToken = !_obscureToken),
                icon: Icon(
                  _obscureToken
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Your token is verified server-side and is never stored on this device.',
            style: context.textStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            key: const ValueKey('teacher_invite_accept_button'),
            onPressed: controller.isSubmitting ? null : _submit,
            icon: controller.isSubmitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.verified_user_outlined),
            label: Text(
              controller.isSubmitting
                  ? 'Verifying Invitation...'
                  : 'Accept Invitation',
            ),
          ),
          if (controller.isUnauthorizedError && widget.onSignOut != null) ...[
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              key: const ValueKey('teacher_invite_relogin_button'),
              onPressed: controller.isSubmitting ? null : widget.onSignOut,
              icon: const Icon(Icons.login),
              label: const Text('Sign in again'),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          TextButton(
            onPressed: controller.isSubmitting ? null : _handleBack,
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildAcceptedState(BuildContext context) {
    final controller = widget.controller;
    final needsReauth = controller.requiresReauthentication;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Teacher Access Activated',
          style: context.textStyles.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        StatusBanner(
          tone: BannerTone.success,
          title: 'Invitation accepted',
          message: needsReauth
              ? 'Your account has been updated to Teacher. Sign in again with your invited email address so your session refreshes with Teacher access and opens the Teacher Dashboard.'
              : 'Your account now has Teacher access. Continue to open your Teacher Dashboard.',
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton.icon(
          key: const ValueKey('teacher_invite_continue_button'),
          onPressed: needsReauth
              ? widget.onReauthenticate
              : widget.onContinueToDashboard,
          icon: Icon(needsReauth ? Icons.login : Icons.space_dashboard),
          label: Text(
            needsReauth ? 'Continue to Sign In' : 'Open Teacher Dashboard',
          ),
        ),
      ],
    );
  }
}
