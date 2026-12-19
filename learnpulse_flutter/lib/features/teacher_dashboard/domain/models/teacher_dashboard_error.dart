/// Categorized failure reasons for production Teacher Dashboard operations.
enum TeacherDashboardFailureKind {
  unauthorized,
  forbidden,
  notFound,
  invalidInput,
  network,
  server,
  unknown,
}

/// Safe, user-facing exception thrown by [ServerpodTeacherDashboardRepository].
class TeacherDashboardRepositoryException implements Exception {
  const TeacherDashboardRepositoryException({
    required this.kind,
    required this.userMessage,
    this.cause,
  });

  final TeacherDashboardFailureKind kind;
  final String userMessage;
  final Object? cause;

  bool get isUnauthorized => kind == TeacherDashboardFailureKind.unauthorized;

  @override
  String toString() =>
      'TeacherDashboardRepositoryException($kind, $userMessage)';
}
