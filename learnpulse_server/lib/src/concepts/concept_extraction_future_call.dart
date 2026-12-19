import 'package:serverpod/serverpod.dart';

import 'concept_graph_service.dart';

/// Background Serverpod FutureCall running idempotent AI concept extraction.
class ConceptExtractionFutureCall extends FutureCall {
  Future<void> extractForJob(Session session, UuidValue jobId) async {
    await ConceptGraphService.instance.runExtractionJob(session, jobId);
  }
}
