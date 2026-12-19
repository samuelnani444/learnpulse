import 'dart:js_interop';
import 'dart:js_interop_unsafe';

/// Opens a short-lived signed download URL in a new browser tab safely.
Future<bool> openSignedUrl(String url) async {
  final parsed = Uri.tryParse(url);
  if (parsed == null || (parsed.scheme != 'https' && parsed.scheme != 'http')) {
    return false;
  }
  final window = globalContext['window'] as JSObject?;
  if (window == null) return false;
  window.callMethod<JSAny?>(
    'open'.toJS,
    url.toJS,
    '_blank'.toJS,
    'noopener,noreferrer'.toJS,
  );
  return true;
}
