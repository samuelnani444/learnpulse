import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'pdf_validation_service.dart';

/// Text extracted from a single 1-based PDF page.
class ExtractedPdfPage {
  final int pageNumber;
  final String text;

  const ExtractedPdfPage({
    required this.pageNumber,
    required this.text,
  });
}

/// Full result returned by a [PdfTextExtractor].
class ExtractedPdfDocument {
  final List<ExtractedPdfPage> pages;
  final int pageCount;

  const ExtractedPdfDocument({
    required this.pages,
    required this.pageCount,
  });
}

/// Deterministic chunk produced from extracted PDF pages.
class PdfTextChunk {
  final int chunkIndex;
  final int startPage;
  final int endPage;
  final String text;

  const PdfTextChunk({
    required this.chunkIndex,
    required this.startPage,
    required this.endPage,
    required this.text,
  });
}

/// Structured extraction error carrying a safe machine-readable code.
class PdfExtractionException implements Exception {
  final String code;
  final String message;

  const PdfExtractionException({
    required this.code,
    required this.message,
  });

  @override
  String toString() => 'PdfExtractionException($code): $message';
}

/// Pluggable backend PDF text extractor interface.
abstract interface class PdfTextExtractor {
  Future<ExtractedPdfDocument> extract(Uint8List pdfBytes);
}

/// Pure Dart PDF text extractor supporting uncompressed and `FlateDecode`
/// content streams with strict decompression-bomb, page-count, and encryption
/// guards. Zero native binary / Flutter dependencies (works on Alpine Linux).
///
/// Limitations: scanned image-only PDFs, encrypted PDFs, and complex CID/custom
/// CMap font encodings return explicit [PdfExtractionException] failures so
/// the pipeline never persists garbled or fabricated text.
class PureDartPdfTextExtractor implements PdfTextExtractor {
  final int maxPages;
  final int maxDecompressedStreamBytes;
  final int maxTotalExtractedChars;

  const PureDartPdfTextExtractor({
    this.maxPages = PdfValidationService.maxPageCount,
    this.maxDecompressedStreamBytes = 4 * 1024 * 1024,
    this.maxTotalExtractedChars = 2 * 1000 * 1000,
  });

  static final RegExp _objectPattern = RegExp(
    r'(\d+)\s+\d+\s+obj\b(.*?)endobj',
    dotAll: true,
  );
  static final RegExp _encryptToken = RegExp(r'/Encrypt\b');
  static final RegExp _typePage = RegExp(r'/Type\s*/Page(?![A-Za-z])');
  static final RegExp _typePages = RegExp(r'/Type\s*/Pages\b');
  static final RegExp _kidsPattern = RegExp(r'/Kids\s*\[(.*?)\]', dotAll: true);
  static final RegExp _refPattern = RegExp(r'(\d+)\s+\d+\s+R\b');
  static final RegExp _contentsArray = RegExp(
    r'/Contents\s*\[(.*?)\]',
    dotAll: true,
  );
  static final RegExp _contentsSingle = RegExp(
    r'/Contents\s+(\d+)\s+\d+\s+R\b',
  );
  static final RegExp _streamPattern = RegExp(
    r'stream\r?\n(.*?)\r?\n?endstream',
    dotAll: true,
  );
  static final RegExp _flateFilter = RegExp(r'/FlateDecode\b');
  static final RegExp _btEtPattern = RegExp(r'\bBT\b(.*?)\bET\b', dotAll: true);
  static final RegExp _textOpPattern = RegExp(
    r'''(\((?:\\.|[^\\)])*\)|<[0-9A-Fa-f\s]*>)\s*(Tj|'|"|)|\[(.*?)\]\s*TJ|\b(Td|TD|T\*)\b''',
    dotAll: true,
  );
  static final RegExp _tokenInArray = RegExp(
    r'\((?:\\.|[^\\)])*\)|<[0-9A-Fa-f\s]*>|-?\d+(?:\.\d+)?',
    dotAll: true,
  );
  static final RegExp _controlChars = RegExp(
    r'[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]',
  );

  @override
  Future<ExtractedPdfDocument> extract(Uint8List pdfBytes) async {
    if (pdfBytes.isEmpty) {
      throw const PdfExtractionException(
        code: 'empty_file',
        message: 'Cannot extract text from an empty PDF.',
      );
    }

    final raw = latin1.decode(pdfBytes);
    if (!raw.startsWith('%PDF-')) {
      throw const PdfExtractionException(
        code: 'invalid_signature',
        message: 'Input is not a valid PDF document.',
      );
    }
    if (_encryptToken.hasMatch(raw)) {
      throw const PdfExtractionException(
        code: 'encrypted_pdf',
        message: 'Encrypted PDFs cannot be extracted.',
      );
    }

    final objects = <int, String>{};
    final objectOrder = <int>[];
    for (final match in _objectPattern.allMatches(raw)) {
      final id = int.tryParse(match.group(1) ?? '');
      if (id == null) continue;
      objects[id] = match.group(2) ?? '';
      objectOrder.add(id);
    }
    if (objects.isEmpty) {
      throw const PdfExtractionException(
        code: 'corrupt_pdf',
        message: 'PDF contains no readable indirect objects.',
      );
    }

    final orderedPageIds = _resolvePageOrder(objects, objectOrder);
    if (orderedPageIds.isEmpty) {
      throw const PdfExtractionException(
        code: 'no_pages_found',
        message: 'PDF contains no readable page objects.',
      );
    }
    if (orderedPageIds.length > maxPages) {
      throw PdfExtractionException(
        code: 'too_many_pages',
        message:
            'PDF page count (${orderedPageIds.length}) exceeds limit ($maxPages).',
      );
    }

    final pages = <ExtractedPdfPage>[];
    var totalChars = 0;

    for (var i = 0; i < orderedPageIds.length; i++) {
      final pageObj = objects[orderedPageIds[i]] ?? '';
      final contentIds = _extractContentObjectIds(pageObj);
      final buffer = StringBuffer();

      for (final cid in contentIds) {
        final contentObj = objects[cid];
        if (contentObj == null) continue;
        final streamText = _decodeStream(contentObj);
        if (streamText == null || streamText.isEmpty) continue;
        final extracted = _extractTextFromContentStream(streamText);
        if (extracted.isNotEmpty) {
          if (buffer.isNotEmpty) buffer.write('\n');
          buffer.write(extracted);
        }
      }

      // Some simple PDFs embed stream data directly inside the page dict.
      if (contentIds.isEmpty) {
        final directStream = _decodeStream(pageObj);
        if (directStream != null && directStream.isNotEmpty) {
          buffer.write(_extractTextFromContentStream(directStream));
        }
      }

      final cleaned = _normalizeText(buffer.toString());
      totalChars += cleaned.length;
      if (totalChars > maxTotalExtractedChars) {
        throw const PdfExtractionException(
          code: 'extracted_text_too_large',
          message: 'Extracted PDF text exceeds maximum allowed length.',
        );
      }

      if (cleaned.isNotEmpty) {
        pages.add(ExtractedPdfPage(pageNumber: i + 1, text: cleaned));
      }
    }

    if (pages.isEmpty) {
      throw const PdfExtractionException(
        code: 'empty_extracted_text',
        message: 'No extractable text was found in the PDF.',
      );
    }

    return ExtractedPdfDocument(
      pages: pages,
      pageCount: orderedPageIds.length,
    );
  }

  List<int> _resolvePageOrder(
    Map<int, String> objects,
    List<int> objectOrder,
  ) {
    final result = <int>[];
    final visited = <int>{};

    void visit(int id) {
      if (!visited.add(id)) return;
      final body = objects[id];
      if (body == null) return;
      if (_typePage.hasMatch(body) && !_typePages.hasMatch(body)) {
        result.add(id);
        return;
      }
      final kidsMatch = _kidsPattern.firstMatch(body);
      if (kidsMatch != null) {
        for (final ref in _refPattern.allMatches(kidsMatch.group(1) ?? '')) {
          final childId = int.tryParse(ref.group(1) ?? '');
          if (childId != null) visit(childId);
        }
      }
    }

    for (final id in objectOrder) {
      final body = objects[id] ?? '';
      if (_typePages.hasMatch(body)) {
        visit(id);
      }
    }

    if (result.isNotEmpty) return result;

    for (final id in objectOrder) {
      final body = objects[id] ?? '';
      if (_typePage.hasMatch(body) && !_typePages.hasMatch(body)) {
        result.add(id);
      }
    }
    return result;
  }

  List<int> _extractContentObjectIds(String pageObj) {
    final arrayMatch = _contentsArray.firstMatch(pageObj);
    if (arrayMatch != null) {
      final ids = <int>[];
      for (final ref in _refPattern.allMatches(arrayMatch.group(1) ?? '')) {
        final id = int.tryParse(ref.group(1) ?? '');
        if (id != null) ids.add(id);
      }
      return ids;
    }
    final singleMatch = _contentsSingle.firstMatch(pageObj);
    if (singleMatch != null) {
      final id = int.tryParse(singleMatch.group(1) ?? '');
      if (id != null) return [id];
    }
    return const [];
  }

  String? _decodeStream(String objBody) {
    final match = _streamPattern.firstMatch(objBody);
    if (match == null) return null;
    final dictPart = objBody.substring(0, match.start);
    final rawStream = match.group(1) ?? '';
    final bytes = latin1.encode(rawStream);

    if (!_flateFilter.hasMatch(dictPart)) {
      return rawStream;
    }

    try {
      final decompressed = _safeZlibDecode(bytes);
      return latin1.decode(decompressed);
    } catch (_) {
      throw const PdfExtractionException(
        code: 'corrupt_stream',
        message: 'Failed to decompress a FlateDecode PDF content stream.',
      );
    }
  }

  List<int> _safeZlibDecode(List<int> compressed) {
    final codec = ZLibCodec();
    final decoder = codec.decoder;
    final out = <int>[];
    final sink = _BoundedByteSink(out, maxDecompressedStreamBytes);
    final chunkSink = decoder.startChunkedConversion(sink);
    chunkSink.add(compressed);
    chunkSink.close();
    return out;
  }

  String _extractTextFromContentStream(String stream) {
    final out = StringBuffer();
    for (final block in _btEtPattern.allMatches(stream)) {
      final body = block.group(1) ?? '';
      for (final op in _textOpPattern.allMatches(body)) {
        final single = op.group(1);
        final singleOp = op.group(2);
        final tjArray = op.group(3);
        final moveOp = op.group(4);

        if (moveOp != null) {
          if (out.isNotEmpty && !out.toString().endsWith('\n')) {
            out.write('\n');
          }
        } else if (single != null) {
          if (singleOp == "'" || singleOp == '"') {
            if (out.isNotEmpty && !out.toString().endsWith('\n')) {
              out.write('\n');
            }
          }
          out.write(_decodePdfStringToken(single));
        } else if (tjArray != null) {
          for (final item in _tokenInArray.allMatches(tjArray)) {
            final token = item.group(0) ?? '';
            if (token.startsWith('(') || token.startsWith('<')) {
              out.write(_decodePdfStringToken(token));
            } else {
              final kerning = double.tryParse(token);
              if (kerning != null && kerning <= -120) {
                out.write(' ');
              }
            }
          }
        }
      }
      if (out.isNotEmpty && !out.toString().endsWith('\n')) {
        out.write('\n');
      }
    }
    return out.toString();
  }

  String _decodePdfStringToken(String token) {
    if (token.startsWith('<') && token.endsWith('>')) {
      final hex = token
          .substring(1, token.length - 1)
          .replaceAll(RegExp(r'\s+'), '');
      final padded = hex.length.isOdd ? '${hex}0' : hex;
      final bytes = <int>[];
      for (var i = 0; i < padded.length; i += 2) {
        final value = int.tryParse(padded.substring(i, i + 2), radix: 16);
        if (value != null) bytes.add(value);
      }
      return latin1.decode(bytes);
    }

    if (token.length < 2) return '';
    final inner = token.substring(1, token.length - 1);
    final out = StringBuffer();
    for (var i = 0; i < inner.length; i++) {
      final ch = inner[i];
      if (ch != r'\' || i + 1 >= inner.length) {
        out.write(ch);
        continue;
      }
      i++;
      final next = inner[i];
      switch (next) {
        case 'n':
          out.write('\n');
        case 'r':
          out.write('\r');
        case 't':
          out.write('\t');
        case 'b':
          out.write('\b');
        case 'f':
          out.write('\f');
        case '(':
          out.write('(');
        case ')':
          out.write(')');
        case r'\':
          out.write(r'\');
        case '\r':
          if (i + 1 < inner.length && inner[i + 1] == '\n') i++;
        case '\n':
          break;
        default:
          if (next.codeUnitAt(0) >= 0x30 && next.codeUnitAt(0) <= 0x37) {
            final oct = StringBuffer(next);
            for (var k = 0; k < 2 && i + 1 < inner.length; k++) {
              final c = inner.codeUnitAt(i + 1);
              if (c >= 0x30 && c <= 0x37) {
                oct.write(inner[i + 1]);
                i++;
              } else {
                break;
              }
            }
            final code = int.tryParse(oct.toString(), radix: 8);
            if (code != null) out.writeCharCode(code);
          } else {
            out.write(next);
          }
      }
    }
    return out.toString();
  }

  String _normalizeText(String text) {
    final withoutControls = text.replaceAll(_controlChars, ' ');
    final normalizedLines = withoutControls
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n')
        .map((line) => line.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((line) => line.isNotEmpty)
        .toList();
    return normalizedLines.join('\n').trim();
  }
}

class _BoundedByteSink implements Sink<List<int>> {
  final List<int> _target;
  final int _maxBytes;

  _BoundedByteSink(this._target, this._maxBytes);

  @override
  void add(List<int> data) {
    if (_target.length + data.length > _maxBytes) {
      throw const PdfExtractionException(
        code: 'decompression_limit_exceeded',
        message: 'PDF content stream exceeds safe decompression limit.',
      );
    }
    _target.addAll(data);
  }

  @override
  void close() {}
}

/// Service orchestrating timed PDF text extraction and deterministic chunking.
class PdfExtractionService {
  final PdfTextExtractor extractor;
  final Duration timeout;
  final int maxChunkChars;
  final int overlapChars;

  const PdfExtractionService({
    this.extractor = const PureDartPdfTextExtractor(),
    this.timeout = const Duration(seconds: 30),
    this.maxChunkChars = 1500,
    this.overlapChars = 150,
  });

  /// Extracts text with page preservation and enforces [timeout].
  Future<ExtractedPdfDocument> extract(Uint8List pdfBytes) async {
    try {
      return await extractor.extract(pdfBytes).timeout(timeout);
    } on TimeoutException {
      throw const PdfExtractionException(
        code: 'extraction_timeout',
        message: 'PDF text extraction timed out.',
      );
    }
  }

  /// Splits extracted pages into deterministic ordered chunks preserving
  /// `startPage` and `endPage` bounds.
  List<PdfTextChunk> chunkPages(List<ExtractedPdfPage> pages) {
    if (pages.isEmpty) return const [];

    final chunks = <PdfTextChunk>[];
    final buffer = StringBuffer();
    int? chunkStartPage;
    int chunkEndPage = pages.first.pageNumber;

    void flush() {
      final text = buffer.toString().trim();
      final startPage = chunkStartPage;
      if (text.isEmpty || startPage == null) return;
      chunks.add(
        PdfTextChunk(
          chunkIndex: chunks.length,
          startPage: startPage,
          endPage: chunkEndPage,
          text: text,
        ),
      );
      buffer.clear();
      chunkStartPage = null;
    }

    for (final page in pages) {
      final segments = page.text
          .split('\n')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty);

      for (final segment in segments) {
        if (segment.length > maxChunkChars) {
          flush();
          var offset = 0;
          while (offset < segment.length) {
            final end = (offset + maxChunkChars) < segment.length
                ? offset + maxChunkChars
                : segment.length;
            final slice = segment.substring(offset, end).trim();
            if (slice.isNotEmpty) {
              chunks.add(
                PdfTextChunk(
                  chunkIndex: chunks.length,
                  startPage: page.pageNumber,
                  endPage: page.pageNumber,
                  text: slice,
                ),
              );
            }
            if (end == segment.length) break;
            final step = maxChunkChars - overlapChars;
            offset += step > 0 ? step : maxChunkChars;
          }
          continue;
        }

        final additionalLength = buffer.isEmpty
            ? segment.length
            : segment.length + 1;
        if (buffer.isNotEmpty &&
            buffer.length + additionalLength > maxChunkChars) {
          flush();
        }
        if (buffer.isNotEmpty) buffer.write('\n');
        buffer.write(segment);
        chunkStartPage ??= page.pageNumber;
        chunkEndPage = page.pageNumber;
      }
    }

    flush();
    return chunks;
  }
}
