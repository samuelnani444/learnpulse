import 'package:flutter/foundation.dart';

import 'app_route.dart';

/// Manages the active workspace role and route navigation state.
class AppRouter extends ChangeNotifier {
  AppRouter({
    AppWorkspaceRole initialRole = AppWorkspaceRole.student,
    AppRoute? initialRoute,
  }) : _role = initialRole,
       _currentRoute = initialRoute ?? AppRoute.defaultForRole(initialRole);

  AppWorkspaceRole _role;
  AppRoute _currentRoute;

  AppWorkspaceRole get role => _role;
  AppRoute get currentRoute => _currentRoute;

  List<AppRoute> get destinations => AppRoute.forRole(_role);

  int get currentIndex {
    final index = destinations.indexOf(_currentRoute);
    return index < 0 ? 0 : index;
  }

  void goTo(AppRoute route) {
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
    if (_role == nextRole && _currentRoute.role == nextRole) return;
    _role = nextRole;
    _currentRoute = AppRoute.defaultForRole(nextRole);
    notifyListeners();
  }
}
