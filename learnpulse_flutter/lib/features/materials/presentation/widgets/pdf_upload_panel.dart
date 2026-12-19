// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../controllers/teacher_materials_controller.dart';
import 'processing_pipeline_stepper.dart';

/// Interactive PDF upload card with validation feedback, progress bar, and
/// simulated 8-stage pipeline visualization.
class PdfUploadPanel extends StatelessWidget {
  const PdfUploadPanel({
    super.key,
    required this.controller,
  });

  final TeacherMaterialsController controller;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final courses = controller.courses;
    final selectedFile = controller.selectedFile;
    final activeDoc = controller.activeUploadDocument;
    final targetCourse = controller.uploadTargetCourse;
    final courseSubjects = targetCourse?.subjects ?? const [];
    final isDemo = controller.isDevelopmentFixture;
    final hasValidFile =
        selectedFile != null && controller.uploadValidationError == null;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.upload_file_outlined, color: colors.brand, size: 20),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  'Upload Course Material (PDF)',
                  style: context.textStyles.titleLarge,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDemo
                      ? colors.warningBackground
                      : colors.successBackground,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: (isDemo ? colors.warning : colors.success)
                        .withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  isDemo ? 'Simulated Local Upload' : 'Private Server Storage',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: isDemo ? colors.warning : colors.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            isDemo
                ? 'Select a PDF up to 10 MB (.pdf extension and %PDF- signature checked). '
                      'Files are processed in local development state until Serverpod cloud storage endpoints are connected.'
                : 'Select a PDF up to 10 MB (.pdf extension, %PDF- header, and SHA-256 checksum verified). '
                      'Files upload directly to private Serverpod storage before background text extraction.',
            style: context.textStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          if (courses.isNotEmpty)
            DropdownButtonFormField<String>(
              key: ValueKey('upload-course-${controller.uploadTargetCourseId}'),
              initialValue: controller.uploadTargetCourseId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Target Course',
                prefixIcon: Icon(Icons.menu_book_outlined),
              ),
              items: [
                for (final course in courses)
                  DropdownMenuItem<String>(
                    value: course.courseId,
                    child: Text(
                      '${course.code} — ${course.title}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: controller.isUploading
                  ? null
                  : controller.setUploadTargetCourse,
            )
          else
            const StatusBanner(
              tone: BannerTone.warning,
              title: 'No owned courses found',
              message:
                  'Create a course in Course Management before uploading course PDFs.',
            ),
          if (courseSubjects.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String?>(
              key: ValueKey(
                'upload-subject-${controller.uploadTargetCourseId}-${controller.uploadTargetSubjectId}',
              ),
              initialValue: controller.uploadTargetSubjectId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Subject (Optional)',
                prefixIcon: Icon(Icons.topic_outlined),
              ),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('General Course Material'),
                ),
                for (final subject in courseSubjects)
                  DropdownMenuItem<String?>(
                    value: subject.subjectId,
                    child: Text(
                      '${subject.code} — ${subject.title}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: controller.isUploading
                  ? null
                  : controller.setUploadTargetSubject,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              FilledButton.icon(
                onPressed: controller.isUploading || courses.isEmpty
                    ? null
                    : controller.pickPdfFromDevice,
                icon: const Icon(Icons.folder_open_outlined, size: 18),
                label: const Text('Select PDF File'),
              ),
              if (isDemo)
                OutlinedButton.icon(
                  onPressed: controller.isUploading
                      ? null
                      : controller.loadSamplePdfFixture,
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('Use Sample PDF Fixture'),
                ),
              if (selectedFile != null) ...[
                FilledButton.icon(
                  key: const ValueKey('teacher_materials_upload_submit_button'),
                  onPressed: controller.isUploading || !hasValidFile
                      ? null
                      : controller.startUploadAndProcessing,
                  icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                  label: Text(
                    controller.isUploading
                        ? (isDemo ? 'Simulating Upload...' : 'Uploading...')
                        : (isDemo ? 'Start Simulated Upload' : 'Upload PDF'),
                  ),
                ),
                TextButton(
                  onPressed: controller.isUploading
                      ? null
                      : controller.clearSelectedFile,
                  child: const Text('Clear'),
                ),
              ],
            ],
          ),
          if (isDemo) ...[
            const SizedBox(height: AppSpacing.xs),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              value: controller.simulateUploadFailure,
              onChanged: controller.isUploading
                  ? null
                  : (value) =>
                        controller.setSimulateUploadFailure(value ?? false),
              title: Text(
                'Simulate processing failure (for testing retry state)',
                style: context.textStyles.bodyMedium,
              ),
            ),
          ],
          if (selectedFile != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.picture_as_pdf_outlined,
                    size: 20,
                    color: hasValidFile ? colors.brand : colors.danger,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selectedFile.fileName,
                          style: context.textStyles.titleSmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${(selectedFile.byteSize / 1024).toStringAsFixed(1)} KB'
                          '${selectedFile.mimeType != null ? ' • ${selectedFile.mimeType}' : ''}',
                          style: context.textStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (controller.uploadValidationError != null) ...[
            const SizedBox(height: AppSpacing.sm),
            StatusBanner(
              tone: BannerTone.danger,
              title: 'PDF validation / upload issue',
              message: controller.uploadValidationError!,
            ),
          ],
          if (controller.uploadFeedback != null) ...[
            const SizedBox(height: AppSpacing.sm),
            StatusBanner(
              tone: BannerTone.success,
              title: isDemo ? 'Simulated upload complete' : 'Upload complete',
              message: controller.uploadFeedback!,
            ),
          ],
          if (activeDoc != null) ...[
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Active Job: ${activeDoc.fileName}',
                    style: context.textStyles.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '${(activeDoc.uploadProgress * 100).round()}%',
                  style: context.textStyles.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            LinearProgressIndicator(
              value: activeDoc.uploadProgress.clamp(0.0, 1.0),
            ),
            const SizedBox(height: AppSpacing.md),
            ProcessingPipelineStepper(
              document: activeDoc,
              isRetrying: controller.isUploading,
              onRetry: () => controller.retryDocument(activeDoc),
            ),
          ],
        ],
      ),
    );
  }
}
