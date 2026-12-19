/// Categorized failure reasons for production Learning Materials operations.
enum MaterialsFailureKind {
  unauthorized,
  forbidden,
  notFound,
  alreadyExists,
  invalidFile,
  invalidInput,
  invalidState,
  storageError,
  extractionFailed,
  network,
  server,
  unknown,
}

/// Safe, user-facing exception thrown by [ServerpodMaterialsRepository].
class MaterialsRepositoryException implements Exception {
  const MaterialsRepositoryException({
    required this.kind,
    required this.userMessage,
    this.cause,
  });

  final MaterialsFailureKind kind;
  final String userMessage;
  final Object? cause;

  bool get isUnauthorized => kind == MaterialsFailureKind.unauthorized;

  @override
  String toString() => 'MaterialsRepositoryException($kind, $userMessage)';
}
