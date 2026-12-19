// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/responsive/breakpoints.dart';
import '../../core/routing/app_route.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/theme_controller.dart';
import '../states/status_banner.dart';

/// Responsive application shell providing desktop sidebar, tablet navigation
/// rail, and mobile drawer + bottom navigation bar.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.router,
    required this.themeController,
    required this.body,
    this.isAuthenticated = false,
    this.userLabel,
    this.onSignOut,
    this.signOutLabel = 'Sign out',
  });

  final AppRouter router;
  final ThemeController themeController;
  final Widget body;
  final bool isAuthenticated;
  final String? userLabel;
  final VoidCallback? onSignOut;
  final String signOutLabel;

  @override
  Widget build(BuildContext context) {
    final viewport = Breakpoints.of(context);
    final colors = context.lpColors;
    final destinations = router.destinations;
    final selectedIndex = router.currentIndex;
    final effectiveBody = router.forbiddenNotice == null
        ? body
        : Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.md,
                  0,
                ),
                child: StatusBanner(
                  tone: BannerTone.danger,
                  title: 'Access Restricted',
                  message: router.forbiddenNotice!,
                  action: TextButton(
                    onPressed: router.clearForbiddenNotice,
                    child: const Text('Dismiss'),
                  ),
                ),
              ),
              Expanded(child: body),
            ],
          );

    return switch (viewport) {
      ViewportSize.desktop => Scaffold(
        backgroundColor: colors.background,
        body: Row(
          children: [
            _DesktopSidebar(
              router: router,
              destinations: destinations,
              selectedIndex: selectedIndex,
            ),
            Expanded(
              child: Column(
                children: [
                  _TopHeaderBar(
                    router: router,
                    themeController: themeController,
                    isAuthenticated: isAuthenticated,
                    userLabel: userLabel,
                    onSignOut: onSignOut,
                    signOutLabel: signOutLabel,
                    showBrandInHeader: false,
                  ),
                  Expanded(child: effectiveBody),
                ],
              ),
            ),
          ],
        ),
      ),
      ViewportSize.tablet => Scaffold(
        backgroundColor: colors.background,
        body: Row(
          children: [
            if (destinations.length >= 2) ...[
              _TabletNavRail(
                router: router,
                destinations: destinations,
                selectedIndex: selectedIndex,
              ),
              VerticalDivider(width: 1, color: colors.border),
            ],
            Expanded(
              child: Column(
                children: [
                  _TopHeaderBar(
                    router: router,
                    themeController: themeController,
                    isAuthenticated: isAuthenticated,
                    userLabel: userLabel,
                    onSignOut: onSignOut,
                    signOutLabel: signOutLabel,
                    showBrandInHeader: destinations.length < 2,
                  ),
                  Expanded(child: effectiveBody),
                ],
              ),
            ),
          ],
        ),
      ),
      ViewportSize.mobile => Scaffold(
        backgroundColor: colors.background,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(AppSpacing.topBarHeight),
          child: _TopHeaderBar(
            router: router,
            themeController: themeController,
            isAuthenticated: isAuthenticated,
            userLabel: userLabel,
            onSignOut: onSignOut,
            signOutLabel: signOutLabel,
            showBrandInHeader: true,
          ),
        ),
        body: effectiveBody,
        bottomNavigationBar: destinations.length < 2
            ? null
            : NavigationBar(
                selectedIndex: selectedIndex,
                onDestinationSelected: router.goToIndex,
                destinations: [
                  for (final route in destinations)
                    NavigationDestination(
                      icon: Icon(route.icon),
                      selectedIcon: Icon(route.selectedIcon),
                      label: route.label,
                    ),
                ],
              ),
      ),
    };
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Row(
      mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
      children: [
        Container(
          width: 34,
          height: 34,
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
        if (!compact) ...[
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'LearnPulse',
                  style: context.textStyles.titleLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Learning Intelligence',
                  style: context.textStyles.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.router,
    required this.destinations,
    required this.selectedIndex,
  });

  final AppRouter router;
  final List<AppRoute> destinations;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;

    return Container(
      width: AppSpacing.sidebarWidth,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(right: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: _BrandMark(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: router.canSwitchWorkspace
                  ? _WorkspaceRoleSwitcher(
                      activeRole: router.role,
                      onChanged: router.setRole,
                    )
                  : _LockedWorkspaceBadge(role: router.role),
            ),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: Text(
                router.role == AppWorkspaceRole.student
                    ? 'STUDENT WORKSPACE'
                    : 'TEACHER WORKSPACE',
                style: context.textStyles.labelSmall,
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                itemCount: destinations.length,
                separatorBuilder: (_, _) => const SizedBox(height: 4),
                itemBuilder: (context, index) {
                  final route = destinations[index];
                  final isSelected = index == selectedIndex;
                  return _SidebarNavItem(
                    route: route,
                    isSelected: isSelected,
                    onTap: () => router.goTo(route),
                  );
                },
              ),
            ),
            Divider(color: colors.border),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 16,
                    color: colors.textMuted,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      'LearnPulse · Web Platform',
                      style: context.textStyles.bodySmall,
                    ),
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

class _SidebarNavItem extends StatelessWidget {
  const _SidebarNavItem({
    required this.route,
    required this.isSelected,
    required this.onTap,
  });

  final AppRoute route;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Material(
      color: isSelected ? colors.brandSubtle : Colors.transparent,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 11,
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? route.selectedIcon : route.icon,
                size: 20,
                color: isSelected ? colors.brand : colors.textMuted,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  route.label,
                  style: context.textStyles.labelLarge?.copyWith(
                    color: isSelected ? colors.brand : colors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabletNavRail extends StatelessWidget {
  const _TabletNavRail({
    required this.router,
    required this.destinations,
    required this.selectedIndex,
  });

  final AppRouter router;
  final List<AppRoute> destinations;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: router.goToIndex,
      labelType: NavigationRailLabelType.all,
      leading: const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: _BrandMark(compact: true),
      ),
      destinations: [
        for (final route in destinations)
          NavigationRailDestination(
            icon: Icon(route.icon),
            selectedIcon: Icon(route.selectedIcon),
            label: Text(route.label),
          ),
      ],
    );
  }
}

class _TopHeaderBar extends StatelessWidget {
  const _TopHeaderBar({
    required this.router,
    required this.themeController,
    required this.isAuthenticated,
    required this.userLabel,
    required this.onSignOut,
    required this.signOutLabel,
    required this.showBrandInHeader,
  });

  final AppRouter router;
  final ThemeController themeController;
  final bool isAuthenticated;
  final String? userLabel;
  final VoidCallback? onSignOut;
  final String signOutLabel;
  final bool showBrandInHeader;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isDark = themeController.isDark(context);
    final isMobile = Breakpoints.isMobile(context);

    return Container(
      height: AppSpacing.topBarHeight,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.md : AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (showBrandInHeader) ...[
              const _BrandMark(compact: true),
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: Text(
                router.currentRoute.label,
                style: context.textStyles.titleLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!Breakpoints.isDesktop(context)) ...[
              if (router.canSwitchWorkspace)
                _CompactRoleButton(
                  role: router.role,
                  onChanged: router.setRole,
                )
              else
                _LockedWorkspaceBadge(role: router.role, compact: true),
              const SizedBox(width: AppSpacing.xs),
            ],
            Tooltip(
              message: isDark
                  ? 'Switch to light theme'
                  : 'Switch to dark theme',
              child: IconButton(
                onPressed: () => themeController.toggleBrightness(context),
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                ),
                tooltip: isDark
                    ? 'Switch to light theme'
                    : 'Switch to dark theme',
              ),
            ),
            if (isAuthenticated) ...[
              const SizedBox(width: AppSpacing.xs),
              if (isMobile)
                IconButton(
                  key: const ValueKey('shell_sign_out_button'),
                  onPressed: onSignOut,
                  icon: const Icon(Icons.logout),
                  tooltip: userLabel != null
                      ? '$signOutLabel ($userLabel)'
                      : signOutLabel,
                )
              else ...[
                if (userLabel != null) ...[
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                        border: Border.all(color: colors.border),
                      ),
                      child: Text(
                        userLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.labelMedium,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                OutlinedButton.icon(
                  key: const ValueKey('shell_sign_out_button'),
                  onPressed: onSignOut,
                  icon: const Icon(Icons.logout, size: 16),
                  label: Text(signOutLabel),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _WorkspaceRoleSwitcher extends StatelessWidget {
  const _WorkspaceRoleSwitcher({
    required this.activeRole,
    required this.onChanged,
  });

  final AppWorkspaceRole activeRole;
  final ValueChanged<AppWorkspaceRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          _RoleSegment(
            label: 'Student',
            icon: Icons.school_outlined,
            selected: activeRole == AppWorkspaceRole.student,
            onTap: () => onChanged(AppWorkspaceRole.student),
          ),
          _RoleSegment(
            label: 'Teacher',
            icon: Icons.co_present_outlined,
            selected: activeRole == AppWorkspaceRole.teacher,
            onTap: () => onChanged(AppWorkspaceRole.teacher),
          ),
        ],
      ),
    );
  }
}

class _RoleSegment extends StatelessWidget {
  const _RoleSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Expanded(
      child: Material(
        color: selected ? colors.surface : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 15,
                  color: selected ? colors.brand : colors.textMuted,
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.labelMedium?.copyWith(
                      color: selected ? colors.textPrimary : colors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CompactRoleButton extends StatelessWidget {
  const _CompactRoleButton({
    required this.role,
    required this.onChanged,
  });

  final AppWorkspaceRole role;
  final ValueChanged<AppWorkspaceRole> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AppWorkspaceRole>(
      tooltip: 'Switch workspace shell',
      initialValue: role,
      onSelected: onChanged,
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: AppWorkspaceRole.student,
          child: Text('Student Workspace'),
        ),
        PopupMenuItem(
          value: AppWorkspaceRole.teacher,
          child: Text('Teacher Workspace'),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: context.lpColors.surfaceSubtle,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: Border.all(color: context.lpColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              role == AppWorkspaceRole.student
                  ? Icons.school_outlined
                  : Icons.co_present_outlined,
              size: 16,
              color: context.lpColors.brand,
            ),
            const SizedBox(width: 6),
            Text(
              role == AppWorkspaceRole.student ? 'Student' : 'Teacher',
              style: context.textStyles.labelMedium,
            ),
            const SizedBox(width: 2),
            const Icon(Icons.arrow_drop_down, size: 18),
          ],
        ),
      ),
    );
  }
}

class _LockedWorkspaceBadge extends StatelessWidget {
  const _LockedWorkspaceBadge({
    required this.role,
    this.compact = false,
  });

  final AppWorkspaceRole role;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final label = role == AppWorkspaceRole.student
        ? (compact ? 'Student' : 'Verified Student')
        : (compact ? 'Teacher' : 'Verified Teacher');
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: compact ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            role == AppWorkspaceRole.student
                ? Icons.school_outlined
                : Icons.co_present_outlined,
            size: 16,
            color: colors.brand,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}
