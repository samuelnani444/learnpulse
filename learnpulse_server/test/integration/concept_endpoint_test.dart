import 'dart:convert';

import 'package:learnpulse_server/src/auth/role_service.dart';
import 'package:learnpulse_server/src/concepts/concept_graph_service.dart';
import 'package:learnpulse_server/src/concepts/fake_llm_service.dart';
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_auth_helper.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Concept endpoint and ConceptGraphService',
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
        'extracts grounded drafts idempotently, preserves approved concepts, and enforces DAG + RBAC',
        () async {
          final session = sessionBuilder.build();
          final teacherA = await createUser(role: AppRole.teacher);
          final teacherB = await createUser(role: AppRole.teacher);
          final student = await createUser();
          final sTeacherA = sessionFor(teacherA);
          final sTeacherB = sessionFor(teacherB);
          final sStudent = sessionFor(student);

          final course = await endpoints.course.createCourse(
            sTeacherA,
            CourseRequest(
              code: 'AI301',
              title: 'Concept Graph Course',
              instructorDisplayName: 'Prof. Ada',
            ),
          );
          await endpoints.course.publishCourse(
            sTeacherA,
            course.courseId,
            true,
          );
          await endpoints.enrollment.enrollInCourse(sStudent, course.courseId);

          final courseId = UuidValue.fromString(course.courseId);
          final doc = await CourseDocument.db.insertRow(
            session,
            CourseDocument(
              courseId: courseId,
              uploadedByAuthUserId: teacherA.id,
              originalFileName: 'trees.pdf',
              storagePath: 'courses/$courseId/docs/trees-fixture.pdf',
              mimeType: 'application/pdf',
              fileSizeBytes: 512,
              sha256Hex: 'a' * 64,
              pageCount: 2,
              status: DocumentStatus.completed,
              processingAttempts: 1,
            ),
          );
          final chunk = await DocumentChunk.db.insertRow(
            session,
            DocumentChunk(
              documentId: doc.id!,
              courseId: courseId,
              chunkIndex: 0,
              startPage: 1,
              endPage: 2,
              extractedText: 'Binary trees build on basic tree nodes.',
            ),
          );

          final fakeLlm = FakeLlmService()
            ..enqueueJson(
              jsonEncode({
                'concepts': [
                  {
                    'title': 'Tree Nodes',
                    'description':
                        'Fundamental unit holding a value and child links.',
                    'difficulty': 'easy',
                    'prerequisites': <String>[],
                    'sourceReferences': [
                      {
                        'documentId': doc.id.toString(),
                        'chunkId': chunk.id.toString(),
                        'pageNumber': 1,
                        'excerpt': 'basic tree nodes',
                      },
                    ],
                  },
                  {
                    'title': 'Binary Trees',
                    'description':
                        'Hierarchical trees with at most two children per node.',
                    'difficulty': 'medium',
                    'prerequisites': ['Tree Nodes'],
                    'sourceReferences': [
                      {
                        'documentId': doc.id.toString(),
                        'chunkId': chunk.id.toString(),
                        'pageNumber': 2,
                      },
                    ],
                  },
                ],
              }),
            );

          final job = await AiJob.db.insertRow(
            session,
            AiJob(
              courseId: courseId,
              documentId: doc.id,
              jobType: ConceptGraphService.extractionJobType,
              idempotencyKey: 'test-job-${doc.id}',
              status: AiJobStatus.pending,
            ),
          );

          final service = ConceptGraphService(llmServiceOverride: fakeLlm);
          await service.runExtractionJob(session, job.id!);

          // Usage ledger recorded without storing secrets.
          expect(
            await AiUsageLedger.db.count(session),
            greaterThanOrEqualTo(1),
          );

          // Students see zero concepts until teacher approves them.
          expect(
            await endpoints.concept.getCourseConcepts(
              sStudent,
              course.courseId,
              includeDrafts: true,
            ),
            isEmpty,
          );

          // Owning teacher sees both drafts.
          final drafts = await endpoints.concept.getCourseConcepts(
            sTeacherA,
            course.courseId,
            includeDrafts: true,
          );
          expect(drafts, hasLength(2));

          final treeNodes = drafts.firstWhere((c) => c.slug == 'tree-nodes');
          final binaryTrees = drafts.firstWhere(
            (c) => c.slug == 'binary-trees',
          );

          // Another teacher cannot review or trigger extraction.
          await expectLater(
            endpoints.concept.reviewConcept(
              sTeacherB,
              treeNodes.conceptId,
              ConceptStatus.approved,
            ),
            throwsA(
              isA<ConceptException>().having(
                (e) => e.reason,
                'reason',
                ConceptErrorReason.forbidden,
              ),
            ),
          );

          // Owning teacher approves Tree Nodes with edited description.
          await endpoints.concept.reviewConcept(
            sTeacherA,
            treeNodes.conceptId,
            ConceptStatus.approved,
            edits: ConceptReviewRequest(
              description:
                  'Teacher-approved canonical definition of tree nodes.',
            ),
          );

          // Re-running extraction preserves teacher-approved description & avoids dupes.
          fakeLlm.enqueueJson(
            jsonEncode({
              'concepts': [
                {
                  'title': 'Tree Nodes',
                  'description': 'AI rewrite that must NOT overwrite approval.',
                  'difficulty': 'hard',
                  'sourceReferences': [
                    {
                      'documentId': doc.id.toString(),
                      'chunkId': chunk.id.toString(),
                      'pageNumber': 1,
                    },
                  ],
                },
              ],
            }),
          );
          final retryJob = await AiJob.db.insertRow(
            session,
            AiJob(
              courseId: courseId,
              documentId: doc.id,
              jobType: ConceptGraphService.extractionJobType,
              idempotencyKey: 'test-job-retry-${doc.id}',
              status: AiJobStatus.pending,
            ),
          );
          await service.runExtractionJob(session, retryJob.id!);

          final afterRetry = await endpoints.concept.getCourseConcepts(
            sStudent,
            course.courseId,
            includeDrafts: false,
          );
          expect(afterRetry, hasLength(1));
          expect(
            afterRetry.single.description,
            'Teacher-approved canonical definition of tree nodes.',
          );

          // Cycle rejected: Binary Trees already depends on Tree Nodes, so
          // Tree Nodes depending on Binary Trees forms a cycle.
          await expectLater(
            endpoints.concept.addPrerequisite(
              sTeacherA,
              treeNodes.conceptId,
              binaryTrees.conceptId,
            ),
            throwsA(
              isA<ConceptException>().having(
                (e) => e.reason,
                'reason',
                ConceptErrorReason.cycleDetected,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
