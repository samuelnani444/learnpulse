import 'package:flutter/foundation.dart';
import 'package:learnpulse_client/learnpulse_client.dart';

import 'app_route.dart';

/// Manages the active workspace role, server-enforced allowed roles, and
/// route navigation state.
class AppRouter extends ChangeNotifier {
  AppRouter({
    AppWorkspaceRole initialRole = AppWorkspaceRole.student,
    AppRoute? initialRoute,
    Set<AppWorkspaceRole>? allowedRoles,
  }) : _role = initialRoute?.role ?? initialRole,
       _currentRoute = initialRoute ?? AppRoute.defaultForRole(initialRole),
       _allowedRoles =
           allowedRoles ??
           const {AppWorkspaceRole.student, AppWorkspaceRole.teacher};

  AppWorkspaceRole _role;
  AppRoute _currentRoute;
  Set<AppWorkspaceRole> _allowedRoles;
  String? _forbiddenNotice;

  AppWorkspaceRole get role => _role;
  AppRoute get currentRoute => _currentRoute;
  Set<AppWorkspaceRole> get allowedRoles => Set.unmodifiable(_allowedRoles);
  bool get canSwitchWorkspace => _allowedRoles.length > 1;
  String? get forbiddenNotice => _forbiddenNotice;

  List<AppRoute> get destinations {
    if (!_allowedRoles.contains(_role)) return const [];
    return AppRoute.forRole(_role);
  }

  int get currentIndex {
    final routes = destinations;
    if (routes.isEmpty) return 0;
    final index = routes.indexOf(_currentRoute);
    return index < 0 ? 0 : index;
  }

  bool isRouteAllowed(AppRoute route) => _allowedRoles.contains(route.role);

  /// Synchronizes permitted workspaces against either offline demo preview or
  /// the server-verified [AppRole] from `studentProfile.getCurrentUser()`.
  ///
  /// Admins do NOT automatically receive teacher or student permissions.
  void syncForAuthState({
    required bool isOfflinePreview,
    AppRole? verifiedRole,
    bool notify = true,
  }) {
    final Set<AppWorkspaceRole> nextAllowed;
    if (isOfflinePreview) {
      nextAllowed = const {AppWorkspaceRole.student, AppWorkspaceRole.teacher};
    } else {
      nextAllowed = switch (verifiedRole) {
        AppRole.student => const {AppWorkspaceRole.student},
        AppRole.teacher => const {AppWorkspaceRole.teacher},
        AppRole.admin || null => const <AppWorkspaceRole>{},
      };
    }

    final changed = !setEquals(_allowedRoles, nextAllowed);
    _allowedRoles = nextAllowed;

    if (nextAllowed.isNotEmpty && !nextAllowed.contains(_role)) {
      _role = nextAllowed.first;
      _currentRoute = AppRoute.defaultForRole(_role);
      _forbiddenNotice = null;
      if (notify) notifyListeners();
      return;
    }

    if (nextAllowed.isEmpty) {
      _forbiddenNotice = null;
    }

    if (changed && notify) {
      notifyListeners();
    }
  }

  void clearForbiddenNotice() {
    if (_forbiddenNotice == null) return;
    _forbiddenNotice = null;
    notifyListeners();
  }

  void goTo(AppRoute route) {
    if (!_allowedRoles.contains(route.role)) {
      _forbiddenNotice =
          'Unauthorized navigation blocked: your verified account role does not permit access to the ${route.role.name} workspace.';
      notifyListeners();
      return;
    }
    _forbiddenNotice = null;
    if (_currentRoute == route && _role == route.role) return;
    _role = route.role;
    _currentRoute = route;
    notifyListeners();
  }

  void goToIndex(int index) {
    final routes = destinations;
    if (index < 0 || index >= routes.length) return;
    goTo(routes[index]);
  }

  void setRole(AppWorkspaceRole nextRole) {
    if (!_allowedRoles.contains(nextRole)) {
      _forbiddenNotice =
          'Workspace switching is disabled for your server-verified account role.';
      notifyListeners();
      return;
    }
    _forbiddenNotice = null;
    if (_role == nextRole && _currentRoute.role == nextRole) return;
    _role = nextRole;
    _currentRoute = AppRoute.defaultForRole(nextRole);
    notifyListeners();
  }
}
