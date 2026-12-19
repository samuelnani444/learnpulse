// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/student_profile.dart';

/// Displays the student avatar, personalized welcome message, academic profile
/// metadata, and an account menu integrated with theme toggle and sign-out.
class StudentProfileHeader extends StatelessWidget {
  const StudentProfileHeader({
    super.key,
    required this.profile,
    this.authenticatedEmail,
    required this.onRefresh,
    this.isRefreshing = false,
    this.onToggleTheme,
    this.onSignOut,
  });

  final StudentProfileSummary profile;
  final String? authenticatedEmail;
  final VoidCallback onRefresh;
  final bool isRefreshing;
  final VoidCallback? onToggleTheme;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);
    final emailToShow =
        authenticatedEmail != null && authenticatedEmail!.isNotEmpty
        ? authenticatedEmail!
        : profile.email;

    final avatar = Container(
      width: isMobile ? 48 : 56,
      height: isMobile ? 48 : 56,
      decoration: BoxDecoration(
        color: colors.brandSubtle,
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.brand.withValues(alpha: 0.35),
          width: 2,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        profile.initials,
        style: context.textStyles.titleLarge?.copyWith(color: colors.brand),
      ),
    );

    final welcomeInfo = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back, ${profile.displayName}',
          style: isMobile
              ? context.textStyles.headlineSmall
              : context.textStyles.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.xxs),
        if (isMobile) ...[
          Text(profile.academicTrack, style: context.textStyles.bodyMedium),
          if (profile.termLabel.isNotEmpty)
            Text(profile.termLabel, style: context.textStyles.bodySmall),
        ] else
          Text(
            profile.termLabel.isNotEmpty
                ? '${profile.academicTrack}  ·  ${profile.termLabel}'
                : profile.academicTrack,
            style: context.textStyles.bodyMedium,
          ),
      ],
    );

    final actions = Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton.icon(
          key: const ValueKey('student_dashboard_refresh_button'),
          onPressed: isRefreshing ? null : onRefresh,
          icon: isRefreshing
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh, size: 17),
          label: Text(isRefreshing ? 'Refreshing...' : 'Refresh'),
        ),
        PopupMenuButton<String>(
          key: const ValueKey('student_account_menu_button'),
          tooltip: 'Student account menu',
          onSelected: (value) {
            if (value == 'theme') {
              onToggleTheme?.call();
            } else if (value == 'sign_out') {
              onSignOut?.call();
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem<String>(
              enabled: false,
              value: 'info',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.displayName,
                    style: context.textStyles.labelLarge,
                  ),
                  Text(emailToShow, style: context.textStyles.bodySmall),
                ],
              ),
            ),
            const PopupMenuDivider(),
            if (onToggleTheme != null)
              const PopupMenuItem<String>(
                value: 'theme',
                child: Row(
                  children: [
                    Icon(Icons.brightness_6_outlined, size: 18),
                    SizedBox(width: AppSpacing.xs),
                    Text('Switch theme'),
                  ],
                ),
              ),
            if (onSignOut != null)
              PopupMenuItem<String>(
                value: 'sign_out',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 18, color: colors.danger),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Sign out',
                      style: TextStyle(color: colors.danger),
                    ),
                  ],
                ),
              ),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceSubtle,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(color: colors.borderStrong),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 17,
                  color: colors.textSecondary,
                ),
                const SizedBox(width: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 160),
                  child: Text(
                    emailToShow,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.labelMedium,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.arrow_drop_down, size: 18),
              ],
            ),
          ),
        ),
      ],
    );

    return AppCard(
      padding: EdgeInsets.all(isMobile ? AppSpacing.md : AppSpacing.lg),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    avatar,
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: welcomeInfo),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                actions,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                avatar,
                const SizedBox(width: AppSpacing.md),
                Expanded(child: welcomeInfo),
                const SizedBox(width: AppSpacing.md),
                actions,
              ],
            ),
    );
  }
}
