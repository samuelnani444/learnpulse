import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import '../../domain/models/picked_pdf_file.dart';

/// Opens a browser file dialog filtered to PDFs using standard `dart:js_interop`.
Future<PickedPdfFile?> pickPdfFile() async {
  final document = globalContext['document'] as JSObject?;
  if (document == null) return null;

  final input = document.callMethod<JSObject>(
    'createElement'.toJS,
    'input'.toJS,
  );
  input['type'] = 'file'.toJS;
  input['accept'] = '.pdf,application/pdf'.toJS;
  input.callMethod<JSAny?>(
    'setAttribute'.toJS,
    'style'.toJS,
    'display:none'.toJS,
  );

  final body = document['body'] as JSObject?;
  body?.callMethod<JSAny?>('appendChild'.toJS, input);

  final completer = Completer<PickedPdfFile?>();

  void completeSafely(PickedPdfFile? value) {
    if (!completer.isCompleted) {
      completer.complete(value);
    }
  }

  final onChange = ((JSAny? _) async {
    try {
      final files = input['files'] as JSObject?;
      final file = files?.callMethod<JSObject?>('item'.toJS, 0.toJS);
      if (file == null) {
        completeSafely(null);
        return;
      }

      final name = (file['name'] as JSString?)?.toDart ?? '';
      final mimeType = (file['type'] as JSString?)?.toDart;
      final promise = file.callMethod<JSPromise<JSArrayBuffer>>(
        'arrayBuffer'.toJS,
      );
      final buffer = await promise.toDart;
      final bytes = buffer.toDart.asUint8List();

      completeSafely(
        PickedPdfFile(
          fileName: name,
          bytes: Uint8List.fromList(bytes),
          mimeType: mimeType,
        ),
      );
    } catch (error) {
      if (!completer.isCompleted) {
        completer.completeError(error);
      }
    }
  }).toJS;

  final onCancel = ((JSAny? _) {
    completeSafely(null);
  }).toJS;

  input.callMethod<JSAny?>('addEventListener'.toJS, 'change'.toJS, onChange);
  input.callMethod<JSAny?>('addEventListener'.toJS, 'cancel'.toJS, onCancel);
  input.callMethod<JSAny?>('click'.toJS);

  try {
    return await completer.future;
  } finally {
    input.callMethod<JSAny?>('remove'.toJS);
  }
}
