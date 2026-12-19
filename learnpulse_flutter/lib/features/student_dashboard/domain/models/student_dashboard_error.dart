/// Machine-readable category for errors surfaced by [StudentDashboardRepository].
enum DashboardFailureKind {
  invalidInput,
  notFound,
  forbidden,
  unauthorized,
  network,
  unexpected,
}

/// Domain exception returned by [StudentDashboardRepository] implementations
/// so dashboard UI and controllers never depend on Serverpod transport types.
class StudentDashboardRepositoryException implements Exception {
  const StudentDashboardRepositoryException({
    required this.kind,
    required this.userMessage,
  });

  final DashboardFailureKind kind;
  final String userMessage;

  bool get isUnauthorized => kind == DashboardFailureKind.unauthorized;
  bool get isForbidden => kind == DashboardFailureKind.forbidden;
  bool get isInvalidInput => kind == DashboardFailureKind.invalidInput;

  @override
  String toString() =>
      'StudentDashboardRepositoryException($kind): $userMessage';
}
