import 'package:serverpod/serverpod.dart';

import 'document_service.dart';

/// Background Serverpod FutureCall executing idempotent PDF validation, text
/// extraction, and deterministic chunk persistence.
class PdfIngestionFutureCall extends FutureCall {
  Future<void> processDocument(Session session, UuidValue documentId) async {
    await DocumentService.instance.processDocument(session, documentId);
  }
}
