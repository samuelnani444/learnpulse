import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Serverpod authentication scopes representing LearnPulse application roles.
abstract final class AppScopes {
  /// Least-privileged role granted to newly registered learners.
  static const Scope student = Scope('student');

  /// Role granted to instructors/faculty (server-assigned only).
  static const Scope teacher = Scope('teacher');

  /// Reserved administrative role (no endpoints exposed in Milestone 3.1).
  static const Scope admin = Scope('admin');

  /// All scope names managed exclusively by LearnPulse role assignment.
  static const Set<String> roleScopeNames = {
    'student',
    'teacher',
    'admin',
  };

  /// Maps an [AppRole] to its corresponding Serverpod [Scope].
  static Scope scopeForRole(AppRole role) => switch (role) {
    AppRole.student => student,
    AppRole.teacher => teacher,
    AppRole.admin => admin,
  };

  /// Returns the matching [AppRole] when [scopeNames] contains exactly one
  /// LearnPulse role scope, failing closed to [AppRole.student] otherwise.
  static AppRole roleFromScopeNames(Set<String> scopeNames) {
    final matching = scopeNames.where(roleScopeNames.contains).toSet();
    if (matching.length != 1) {
      return AppRole.student;
    }
    return switch (matching.single) {
      'teacher' => AppRole.teacher,
      'admin' => AppRole.admin,
      _ => AppRole.student,
    };
  }

  /// Returns a copy of [existingScopeNames] with any existing LearnPulse role
  /// scopes replaced by the single scope for [role], preserving unrelated scopes.
  static Set<Scope> replaceRoleScope(
    Set<String> existingScopeNames,
    AppRole role,
  ) {
    final nextScopeNames = existingScopeNames
        .where((name) => !roleScopeNames.contains(name))
        .toSet();
    final roleScopeName = scopeForRole(role).name;
    if (roleScopeName != null) {
      nextScopeNames.add(roleScopeName);
    }
    return nextScopeNames.map(Scope.new).toSet();
  }
}
