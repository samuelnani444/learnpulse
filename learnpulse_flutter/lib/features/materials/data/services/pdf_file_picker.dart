import 'pdf_file_picker_stub.dart'
    if (dart.library.js_interop) 'pdf_file_picker_web.dart'
    as impl;
import '../../domain/models/picked_pdf_file.dart';

/// Platform-safe PDF file picker (browser `<input type="file">` on Web, no-op on VM).
abstract final class PdfFilePicker {
  static Future<PickedPdfFile?> pickPdf() => impl.pickPdfFile();
}
