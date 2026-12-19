import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:learnpulse_server/src/documents/pdf_extraction_service.dart';
import 'package:learnpulse_server/src/documents/pdf_validation_service.dart';
import 'package:test/test.dart';

Uint8List _buildSimplePdf({
  required List<String> pageLines,
  bool flateDecode = false,
  bool encrypted = false,
}) {
  final buffer = StringBuffer();
  buffer.writeln('%PDF-1.4');

  // Object 1: Catalog, Object 2: Pages
  final pageIds = <int>[];
  final contentEntries = <String>[];
  var nextObjId = 3;

  for (var i = 0; i < pageLines.length; i++) {
    final pageId = nextObjId++;
    final contentId = nextObjId++;
    pageIds.add(pageId);

    final rawContent = 'BT /F1 12 Tf 72 720 Td (${pageLines[i]}) Tj ET';
    final String streamData;
    final String filterEntry;
    if (flateDecode) {
      final compressed = ZLibCodec().encode(latin1.encode(rawContent));
      streamData = latin1.decode(compressed);
      filterEntry = '/Filter /FlateDecode ';
    } else {
      streamData = rawContent;
      filterEntry = '';
    }

    contentEntries.add(
      '$pageId 0 obj\n<< /Type /Page /Parent 2 0 R /Contents $contentId 0 R >>\nendobj\n',
    );
    contentEntries.add(
      '$contentId 0 obj\n<< $filterEntry/Length ${streamData.length} >>\nstream\n$streamData\nendstream\nendobj\n',
    );
  }

  final kids = pageIds.map((id) => '$id 0 R').join(' ');
  final encryptEntry = encrypted ? ' /Encrypt 99 0 R' : '';
  buffer.write(
    '1 0 obj\n<< /Type /Catalog /Pages 2 0 R$encryptEntry >>\nendobj\n',
  );
  buffer.write(
    '2 0 obj\n<< /Type /Pages /Kids [$kids] /Count ${pageIds.length} >>\nendobj\n',
  );
  for (final entry in contentEntries) {
    buffer.write(entry);
  }
  buffer.writeln('trailer\n<< /Root 1 0 R >>');
  buffer.writeln('%%EOF');
  return Uint8List.fromList(latin1.encode(buffer.toString()));
}

void main() {
  group('PdfValidationService metadata & paths', () {
    test(
      'sanitizes valid filenames and rejects path traversal or wrong ext',
      () {
        expect(
          PdfValidationService.sanitizeFileName('  Lecture 1.pdf  '),
          'Lecture 1.pdf',
        );
        for (final bad in [
          '',
          '../secret.pdf',
          'sub/file.pdf',
          r'sub\file.pdf',
          'notes.txt',
          '.pdf',
          'bad\x00name.pdf',
          '${'a' * 160}.pdf',
        ]) {
          expect(
            () => PdfValidationService.sanitizeFileName(bad),
            throwsA(isA<FormatException>()),
          );
        }
      },
    );

    test('validates metadata bounds and normalizes SHA-256', () {
      final hash = 'A' * 64;
      final meta = PdfValidationService.validateUploadMetadata(
        fileName: 'chapter1.pdf',
        byteSize: 1024,
        sha256Hex: hash,
      );
      expect(meta.sha256Hex, 'a' * 64);
      expect(meta.mimeType, 'application/pdf');

      expect(
        () => PdfValidationService.validateUploadMetadata(
          fileName: 'chapter1.pdf',
          byteSize: 0,
          sha256Hex: hash,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => PdfValidationService.validateUploadMetadata(
          fileName: 'chapter1.pdf',
          byteSize: PdfValidationService.maxFileSizeBytes + 1,
          sha256Hex: hash,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => PdfValidationService.validateUploadMetadata(
          fileName: 'chapter1.pdf',
          byteSize: 1024,
          sha256Hex: 'not-a-hash',
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => PdfValidationService.validateUploadMetadata(
          fileName: 'chapter1.pdf',
          byteSize: 1024,
          sha256Hex: hash,
          mimeType: 'text/plain',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('derives deterministic server-side storage paths from UUIDs', () {
      final path = PdfValidationService.deriveStoragePath(
        courseId: '550E8400-E29B-41D4-A716-446655440000',
        documentId: '660E8400-E29B-41D4-A716-446655440001',
      );
      expect(
        path,
        'courses/550e8400-e29b-41d4-a716-446655440000/docs/660e8400-e29b-41d4-a716-446655440001.pdf',
      );
      expect(
        () => PdfValidationService.deriveStoragePath(
          courseId: '../evil',
          documentId: '660e8400-e29b-41d4-a716-446655440001',
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('PdfValidationService.validateBytes', () {
    test('accepts valid PDF with matching checksum and size', () {
      final pdf = _buildSimplePdf(pageLines: ['Binary Trees Overview']);
      final hash = PdfValidationService.computeSha256Hex(pdf);
      final result = PdfValidationService.validateBytes(
        pdf,
        expectedSha256Hex: hash,
        declaredByteSize: pdf.length,
      );
      expect(result.actualSizeBytes, pdf.length);
      expect(result.sha256Hex, hash);
      expect(result.estimatedPageCount, 1);
    });

    test(
      'rejects empty, oversized, spoofed signature, checksum mismatch, corrupt, and encrypted PDFs',
      () {
        expect(
          () => PdfValidationService.validateBytes(
            Uint8List(0),
            expectedSha256Hex: 'a' * 64,
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'empty_file',
            ),
          ),
        );

        final fake = Uint8List.fromList(utf8.encode('NOT A PDF FILE'));
        expect(
          () => PdfValidationService.validateBytes(
            fake,
            expectedSha256Hex: PdfValidationService.computeSha256Hex(fake),
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'invalid_signature',
            ),
          ),
        );

        final valid = _buildSimplePdf(pageLines: ['Hello']);
        expect(
          () => PdfValidationService.validateBytes(
            valid,
            expectedSha256Hex: '0' * 64,
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'checksum_mismatch',
            ),
          ),
        );

        final sizeMismatchHash = PdfValidationService.computeSha256Hex(valid);
        expect(
          () => PdfValidationService.validateBytes(
            valid,
            expectedSha256Hex: sizeMismatchHash,
            declaredByteSize: valid.length + 10,
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'size_mismatch',
            ),
          ),
        );

        final corrupt = Uint8List.fromList(
          utf8.encode('%PDF-1.4\n1 0 obj\nbroken'),
        );
        expect(
          () => PdfValidationService.validateBytes(
            corrupt,
            expectedSha256Hex: PdfValidationService.computeSha256Hex(corrupt),
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'corrupt_pdf',
            ),
          ),
        );

        final encrypted = _buildSimplePdf(
          pageLines: ['Secret'],
          encrypted: true,
        );
        expect(
          () => PdfValidationService.validateBytes(
            encrypted,
            expectedSha256Hex: PdfValidationService.computeSha256Hex(encrypted),
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'encrypted_pdf',
            ),
          ),
        );

        final oversized = Uint8List(PdfValidationService.maxFileSizeBytes + 1);
        expect(
          () => PdfValidationService.validateBytes(
            oversized,
            expectedSha256Hex: 'a' * 64,
          ),
          throwsA(
            isA<PdfValidationException>().having(
              (e) => e.code,
              'code',
              'file_too_large',
            ),
          ),
        );
      },
    );

    test('rejects PDFs exceeding page count limit', () {
      final manyPages = List.generate(
        PdfValidationService.maxPageCount + 1,
        (i) => 'Page $i',
      );
      final pdf = _buildSimplePdf(pageLines: manyPages);
      expect(
        () => PdfValidationService.validateBytes(
          pdf,
          expectedSha256Hex: PdfValidationService.computeSha256Hex(pdf),
        ),
        throwsA(
          isA<PdfValidationException>().having(
            (e) => e.code,
            'code',
            'too_many_pages',
          ),
        ),
      );
    });
  });

  group('PdfExtractionService', () {
    test(
      'extracts text and preserves page numbers for uncompressed and FlateDecode PDFs',
      () async {
        const service = PdfExtractionService(
          maxChunkChars: 40,
          overlapChars: 10,
        );
        final plain = _buildSimplePdf(
          pageLines: ['Page one introduces graphs', 'Page two covers BFS'],
        );
        final extractedPlain = await service.extract(plain);
        expect(extractedPlain.pageCount, 2);
        expect(extractedPlain.pages[0].pageNumber, 1);
        expect(extractedPlain.pages[0].text, contains('introduces graphs'));
        expect(extractedPlain.pages[1].pageNumber, 2);
        expect(extractedPlain.pages[1].text, contains('BFS'));

        final flate = _buildSimplePdf(
          pageLines: ['Compressed stream content'],
          flateDecode: true,
        );
        final extractedFlate = await service.extract(flate);
        expect(extractedFlate.pageCount, 1);
        expect(extractedFlate.pages.single.text, 'Compressed stream content');

        final chunks = service.chunkPages(extractedPlain.pages);
        expect(chunks.length, greaterThanOrEqualTo(2));
        expect(chunks.first.chunkIndex, 0);
        expect(chunks.first.startPage, 1);
        expect(chunks.last.endPage, 2);
      },
    );

    test('rejects encrypted and empty-text PDFs', () async {
      const service = PdfExtractionService();
      final encrypted = _buildSimplePdf(pageLines: ['Hidden'], encrypted: true);
      await expectLater(
        service.extract(encrypted),
        throwsA(
          isA<PdfExtractionException>().having(
            (e) => e.code,
            'code',
            'encrypted_pdf',
          ),
        ),
      );

      final blankPage = _buildSimplePdf(pageLines: ['   ']);
      await expectLater(
        service.extract(blankPage),
        throwsA(
          isA<PdfExtractionException>().having(
            (e) => e.code,
            'code',
            'empty_extracted_text',
          ),
        ),
      );
    });
  });
}
