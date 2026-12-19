/// Non-web stub returning `false` so callers display the signed URL fallback
/// cleanly in headless tests or unsupported runtimes.
Future<bool> openSignedUrl(String url) async => false;
