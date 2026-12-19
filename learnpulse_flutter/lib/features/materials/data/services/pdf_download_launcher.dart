import 'pdf_download_launcher_stub.dart'
    if (dart.library.js_interop) 'pdf_download_launcher_web.dart'
    as impl;

/// Platform-safe launcher for opening short-lived signed PDF download URLs.
abstract final class PdfDownloadLauncher {
  static Future<bool> openSignedUrl(String url) => impl.openSignedUrl(url);
}
