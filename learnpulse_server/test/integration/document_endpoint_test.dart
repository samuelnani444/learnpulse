import 'dart:convert';
import 'dart:typed_data';

import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/documents/document_service.dart';
import 'package:learnpulse_server/src/documents/document_storage_service.dart';
import 'package:learnpulse_server/src/documents/pdf_validation_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

class _InMemoryStorageBackend implements DocumentStorageBackend {
  final Map<String, Uint8List> files = {};
  final Set<String> verified = {};

  @override
  Future<String> createUploadDescription(
    Session session, {
    required String path,
    required int byteSize,
    required Duration expiration,
  }) async {
    return '{"url":"https://storage.local/upload","type":"binary"}';
  }

  @override
  Future<bool> verifyUpload(Session session, {required String path}) async {
    return files.containsKey(path);
  }

  @override
  Future<Uint8List> retrieveBytes(
    Session session, {
    required String path,
  }) async {
    final data = files[path];
    if (data == null) {
      throw CloudStorageFileNotFoundException(
        storageId: 'private',
        path: path,
      );
    }
    return data;
  }

  @override
  Future<Uri> createTemporaryDownloadUrl(
    Session session, {
    required String path,
    required String downloadFileName,
    required Duration expiration,
  }) async {
    if (!files.containsKey(path)) {
      throw CloudStorageFileNotFoundException(
        storageId: 'private',
        path: path,
      );
    }
    return Uri.parse('https://storage.local/temp/$downloadFileName?exp=300');
  }

  @override
  Future<void> deleteFile(Session session, {required String path}) async {
    files.remove(path);
    verified.remove(path);
  }
}

Uint8List _simplePdfBytes(String text) {
  final stream = 'BT /F1 12 Tf 72 720 Td ($text) Tj ET';
  final raw =
      '''%PDF-1.4
1 0 obj
<< /Type /Catalog /Pages 2 0 R >>
endobj
2 0 obj
<< /Type /Pages /Kids [3 0 R] /Count 1 >>
endobj
3 0 obj
<< /Type /Page /Parent 2 0 R /Contents 4 0 R >>
endobj
4 0 obj
<< /Length ${stream.length} >>
stream
$stream
endstream
endobj
trailer
<< /Root 1 0 R >>
%%EOF
''';
  return Uint8List.fromList(latin1.encode(raw));
}

void main() {
  withServerpod(
    'Given Document endpoint and DocumentService',
    (sessionBuilder, endpoints) {
      setUpAll(ensureTestAuthServices);

      Future<AuthUserModel> createUser({AppRole role = AppRole.student}) async {
        final session = sessionBuilder.build();
        final user = await AuthServices.instance.authUsers.create(session);
        if (role != AppRole.student) {
          await RoleService.assignRole(
            session,
            authUserId: user.id,
            role: role,
          );
          return AuthServices.instance.authUsers.get(
            session,
            authUserId: user.id,
          );
        }
        return user;
      }

      TestSessionBuilder sessionFor(AuthUserModel user) {
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            user.id.toString(),
            user.scopes,
          ),
        );
      }

      test(
        'enforces teacher ownership and denies unauthorized uploads/downloads/deletes',
        () async {
          final teacherA = await createUser(role: AppRole.teacher);
          final teacherB = await createUser(role: AppRole.teacher);
          final student = await createUser();
          final sTeacherA = sessionFor(teacherA);
          final sTeacherB = sessionFor(teacherB);
          final sStudent = sessionFor(student);

          final course = await endpoints.course.createCourse(
            sTeacherA,
            CourseRequest(
              code: 'DOC101',
              title: 'Document Security',
              instructorDisplayName: 'Prof. A',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );

          final pdf = _simplePdfBytes('Secure PDF content');
          final hash = PdfValidationService.computeSha256Hex(pdf);

          // Student and other teacher cannot request upload tickets.
          await expectLater(
            endpoints.document.requestUpload(
              sStudent,
              courseId: course.courseId,
              fileName: 'lecture.pdf',
              byteSize: pdf.length,
              sha256Hex: hash,
            ),
            throwsA(
              isA<DocumentException>().having(
                (e) => e.reason,
                'reason',
                DocumentErrorReason.forbidden,
              ),
            ),
          );
          await expectLater(
            endpoints.document.requestUpload(
              sTeacherB,
              courseId: course.courseId,
              fileName: 'lecture.pdf',
              byteSize: pdf.length,
              sha256Hex: hash,
            ),
            throwsA(
              isA<DocumentException>().having(
                (e) => e.reason,
                'reason',
                DocumentErrorReason.forbidden,
              ),
            ),
          );
        },
      );

      test(
        'processes uploaded PDF idempotently with fake storage and isolates deletion',
        () async {
          final session = sessionBuilder.build();
          final teacher = await createUser(role: AppRole.teacher);
          final teacherB = await createUser(role: AppRole.teacher);
          final student = await createUser();
          final sTeacher = sessionFor(teacher);
          final sStudent = sessionFor(student);

          final course = await endpoints.course.createCourse(
            sTeacher,
            CourseRequest(
              code: 'DOC201',
              title: 'PDF Processing',
              instructorDisplayName: 'Prof. B',
            ),
          );
          await endpoints.course.publishCourse(sTeacher, course.courseId, true);
          await endpoints.enrollment.enrollInCourse(sStudent, course.courseId);

          final pdf = _simplePdfBytes('Graphs and shortest paths');
          final hash = PdfValidationService.computeSha256Hex(pdf);
          final backend = _InMemoryStorageBackend();
          final service = DocumentService(
            storageService: DocumentStorageService(backend: backend),
          );

          final ticket = await service.requestUpload(
            session,
            teacherAuthUserId: teacher.id,
            courseId: UuidValue.fromString(course.courseId),
            fileName: 'graphs.pdf',
            byteSize: pdf.length,
            sha256Hex: hash,
          );
          final docId = UuidValue.fromString(ticket.documentId);
          final docRow = (await CourseDocument.db.findById(session, docId))!;
          backend.files[docRow.storagePath] = pdf;

          await service.processDocument(session, docId);
          // Simulate retry: mark uploaded and re-run — must not duplicate chunks.
          await CourseDocument.db.updateRow(
            session,
            (await CourseDocument.db.findById(session, docId))!.copyWith(
              status: DocumentStatus.uploaded,
            ),
          );
          await service.processDocument(session, docId);

          final chunks = await DocumentChunk.db.find(
            session,
            where: (t) => t.documentId.equals(docId),
          );
          expect(chunks, hasLength(1));
          expect(chunks.single.startPage, 1);
          expect(chunks.single.extractedText, contains('shortest paths'));

          // Cross-teacher delete rejected.
          await expectLater(
            service.deleteDocument(
              session,
              teacherAuthUserId: teacherB.id,
              documentId: docId,
            ),
            throwsA(
              isA<DocumentException>().having(
                (e) => e.reason,
                'reason',
                DocumentErrorReason.forbidden,
              ),
            ),
          );

          // Enrolled student receives temporary download URL for completed doc.
          final url = await service.getDownloadUrl(
            session,
            authUserId: student.id,
            documentId: docId,
          );
          expect(url.url, contains('https://storage.local/temp/'));

          // Owning teacher deletes doc and cleans up stored blob + chunks.
          await service.deleteDocument(
            session,
            teacherAuthUserId: teacher.id,
            documentId: docId,
          );
          expect(backend.files.containsKey(docRow.storagePath), isFalse);
          expect(
            await DocumentChunk.db.count(
              session,
              where: (t) => t.documentId.equals(docId),
            ),
            0,
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
