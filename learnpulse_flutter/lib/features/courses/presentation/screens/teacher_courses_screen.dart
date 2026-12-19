// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/metric_tile.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/course_models.dart';
import '../../domain/validators/course_input_validator.dart';
import '../controllers/teacher_courses_controller.dart';

/// Responsive screen for Teacher Course creation, editing, publish/unpublish,
/// and per-course Subject management.
class TeacherCoursesScreen extends StatefulWidget {
  const TeacherCoursesScreen({
    super.key,
    required this.controller,
  });

  final TeacherCoursesController controller;

  @override
  State<TeacherCoursesScreen> createState() => _TeacherCoursesScreenState();
}

class _TeacherCoursesScreenState extends State<TeacherCoursesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
    if (!widget.controller.isLoading) {
      widget.controller.loadCourses();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openCourseForm({TeacherCourseItem? existing}) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _CourseFormDialog(
        existing: existing,
        onSubmit: (input) async {
          if (existing == null) {
            return widget.controller.createCourse(input);
          }
          return widget.controller.updateCourse(existing.courseId, input);
        },
      ),
    );
  }

  Future<void> _openSubjectsManager(TeacherCourseItem course) async {
    widget.controller.loadSubjects(course);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _TeacherSubjectsDialog(
        controller: widget.controller,
        course: course,
      ),
    );
    if (mounted) {
      widget.controller.clearSubjects();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        elevation: 0,
        title: Text(
          'Course & Subject Management',
          style: context.textStyles.titleLarge,
        ),
        actions: [
          ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) {
              return IconButton(
                key: const ValueKey('teacher_courses_refresh_button'),
                tooltip: 'Refresh courses',
                onPressed: widget.controller.isLoading
                    ? null
                    : () => widget.controller.loadCourses(),
                icon: const Icon(Icons.refresh),
              );
            },
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final controller = widget.controller;
          if (controller.isLoading && !controller.hasLoaded) {
            return const LoadingStateView(
              message: 'Loading your managed courses...',
            );
          }

          if (controller.errorMessage != null && !controller.hasLoaded) {
            return ErrorStateView(
              title: 'Could not load teacher courses',
              message: controller.errorMessage!,
              onRetry: controller.loadCourses,
            );
          }

          return _buildBody(context, controller);
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TeacherCoursesController controller,
  ) {
    final isMobile = Breakpoints.isMobile(context);
    final filtered = controller.filteredCourses;

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (controller.isLoading) ...[
              const LinearProgressIndicator(minHeight: 2),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.isDevelopmentFixture) ...[
              const StatusBanner(
                key: ValueKey('teacher_courses_dev_banner'),
                tone: BannerTone.warning,
                title: 'Development Preview Data',
                message:
                    'Offline demo preview is active. Course and subject edits remain in local development state.',
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.errorMessage != null) ...[
              StatusBanner(
                tone: BannerTone.danger,
                title: 'Refresh Failed',
                message: controller.errorMessage!,
                action: TextButton(
                  onPressed: () =>
                      controller.loadCourses(preserveFeedback: true),
                  child: const Text('Retry'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.actionError != null) ...[
              StatusBanner(
                tone: BannerTone.danger,
                title: 'Course Action Failed',
                message: controller.actionError!,
                action: TextButton(
                  onPressed: controller.clearFeedback,
                  child: const Text('Dismiss'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (controller.successMessage != null) ...[
              StatusBanner(
                tone: BannerTone.success,
                title: 'Changes Saved',
                message: controller.successMessage!,
                action: TextButton(
                  onPressed: controller.clearFeedback,
                  child: const Text('Dismiss'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            SectionHeader(
              isPageTitle: true,
              title: 'Managed Courses',
              subtitle:
                  'Create courses, manage syllabus subjects, and control student catalog visibility.',
              trailing: FilledButton.icon(
                key: const ValueKey('teacher_create_course_button'),
                onPressed: () => _openCourseForm(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Create Course'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            ResponsiveGrid(
              desktopColumns: 4,
              tabletColumns: 2,
              mobileColumns: 1,
              children: [
                MetricTile(
                  label: 'Total Courses',
                  value: '${controller.totalCoursesCount}',
                  caption: 'Owned by you',
                  icon: Icons.library_books_outlined,
                ),
                MetricTile(
                  label: 'Published',
                  value: '${controller.publishedCount}',
                  caption: 'Visible to students',
                  icon: Icons.public_outlined,
                ),
                MetricTile(
                  label: 'Drafts',
                  value: '${controller.draftCount}',
                  caption: 'Hidden from catalog',
                  icon: Icons.edit_note_outlined,
                ),
                MetricTile(
                  label: 'Active Enrollments',
                  value: '${controller.totalActiveEnrollments}',
                  caption: 'Across all courses',
                  icon: Icons.groups_outlined,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: isMobile ? double.infinity : 300,
                  child: TextField(
                    key: const ValueKey('teacher_courses_search_field'),
                    controller: _searchController,
                    onChanged: controller.setSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Search courses by code or title',
                      prefixIcon: const Icon(Icons.search, size: 19),
                      suffixIcon: controller.searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                controller.setSearchQuery('');
                              },
                              icon: const Icon(Icons.clear, size: 18),
                              tooltip: 'Clear search',
                            )
                          : null,
                    ),
                  ),
                ),
                for (final filter in TeacherCourseFilter.values)
                  ChoiceChip(
                    key: ValueKey('teacher_courses_filter_${filter.name}'),
                    label: Text(_filterLabel(filter)),
                    selected: controller.filter == filter,
                    onSelected: (_) => controller.setFilter(filter),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            if (controller.courses.isEmpty)
              AppCard(
                child: EmptyStateView(
                  icon: Icons.library_add_outlined,
                  title: 'No courses created yet',
                  message:
                      'Create your first course to organize subjects, upload materials, and open student enrollment.',
                  actionLabel: 'Create Course',
                  onAction: () => _openCourseForm(),
                ),
              )
            else if (filtered.isEmpty)
              AppCard(
                child: EmptyStateView(
                  icon: Icons.filter_list_off_outlined,
                  title: 'No courses match your filter',
                  message:
                      'Clear your search query or select All to view every owned course.',
                  actionLabel: 'Show All Courses',
                  onAction: () {
                    _searchController.clear();
                    controller.setSearchQuery('');
                    controller.setFilter(TeacherCourseFilter.all);
                  },
                ),
              )
            else
              ResponsiveGrid(
                desktopColumns: 3,
                tabletColumns: 2,
                mobileColumns: 1,
                children: [
                  for (final course in filtered)
                    _TeacherManagedCourseCard(
                      course: course,
                      isBusy: controller.busyCourseId == course.courseId,
                      onEdit: () => _openCourseForm(existing: course),
                      onTogglePublish: () => controller.togglePublish(course),
                      onManageSubjects: () => _openSubjectsManager(course),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  String _filterLabel(TeacherCourseFilter filter) {
    return switch (filter) {
      TeacherCourseFilter.all => 'All',
      TeacherCourseFilter.published => 'Published',
      TeacherCourseFilter.draft => 'Drafts',
    };
  }
}

class _TeacherManagedCourseCard extends StatelessWidget {
  const _TeacherManagedCourseCard({
    required this.course,
    required this.isBusy,
    required this.onEdit,
    required this.onTogglePublish,
    required this.onManageSubjects,
  });

  final TeacherCourseItem course;
  final bool isBusy;
  final VoidCallback onEdit;
  final VoidCallback onTogglePublish;
  final VoidCallback onManageSubjects;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.brandSubtle,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  course.code,
                  style: context.textStyles.labelMedium?.copyWith(
                    color: colors.brand,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: course.isPublished
                      ? colors.successBackground
                      : colors.warningBackground,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  course.isPublished ? 'Published' : 'Draft',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: course.isPublished ? colors.success : colors.warning,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            course.title,
            style: context.textStyles.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${course.subjectCount} subject(s) · ${course.activeEnrollmentCount} enrolled',
            style: context.textStyles.bodySmall,
          ),
          if (course.description != null && course.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              course.description!,
              style: context.textStyles.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              OutlinedButton.icon(
                key: ValueKey('teacher_course_edit_${course.courseId}'),
                onPressed: isBusy ? null : onEdit,
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit'),
              ),
              OutlinedButton.icon(
                key: ValueKey('teacher_course_subjects_${course.courseId}'),
                onPressed: isBusy ? null : onManageSubjects,
                icon: const Icon(Icons.list_alt_outlined, size: 16),
                label: const Text('Subjects'),
              ),
              FilledButton.tonal(
                key: ValueKey('teacher_course_publish_${course.courseId}'),
                onPressed: isBusy ? null : onTogglePublish,
                child: Text(
                  isBusy
                      ? 'Saving...'
                      : (course.isPublished ? 'Unpublish' : 'Publish'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CourseFormDialog extends StatefulWidget {
  const _CourseFormDialog({
    required this.onSubmit,
    this.existing,
  });

  final TeacherCourseItem? existing;
  final Future<({TeacherCourseItem? course, String? error})> Function(
    CourseFormInput input,
  )
  onSubmit;

  @override
  State<_CourseFormDialog> createState() => _CourseFormDialogState();
}

class _CourseFormDialogState extends State<_CourseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _instructorController;

  bool _isSaving = false;
  String? _serverError;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(text: widget.existing?.code ?? '');
    _titleController = TextEditingController(
      text: widget.existing?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existing?.description ?? '',
    );
    _instructorController = TextEditingController(
      text: widget.existing?.instructorName ?? '',
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _instructorController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
      _serverError = null;
    });

    final result = await widget.onSubmit(
      CourseFormInput(
        code: _codeController.text,
        title: _titleController.text,
        description: _descriptionController.text,
        instructorDisplayName: _instructorController.text,
      ),
    );

    if (!mounted) return;
    if (result.error != null) {
      setState(() {
        _isSaving = false;
        _serverError = result.error;
      });
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isEdit = widget.existing != null;

    return AlertDialog(
      backgroundColor: colors.surface,
      title: Text(isEdit ? 'Edit Course' : 'Create New Course'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_serverError != null) ...[
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Validation / Server Error',
                    message: _serverError!,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                TextFormField(
                  key: const ValueKey('course_form_code_field'),
                  controller: _codeController,
                  enabled: !_isSaving,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Course Code',
                    hintText: 'e.g. CS101',
                  ),
                  validator: (value) => CourseInputValidator.validateCode(
                    value,
                    fieldName: 'Course code',
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('course_form_title_field'),
                  controller: _titleController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Course Title',
                    hintText: 'e.g. Data Structures & Algorithms',
                  ),
                  validator: CourseInputValidator.validateCourseTitle,
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('course_form_instructor_field'),
                  controller: _instructorController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Instructor Display Name (Optional)',
                  ),
                  validator: CourseInputValidator.validateInstructorDisplayName,
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('course_form_description_field'),
                  controller: _descriptionController,
                  enabled: !_isSaving,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Description (Optional)',
                  ),
                  validator: CourseInputValidator.validateDescription,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('course_form_submit_button'),
          onPressed: _isSaving ? null : _submit,
          child: Text(_isSaving ? 'Saving...' : (isEdit ? 'Save' : 'Create')),
        ),
      ],
    );
  }
}

class _TeacherSubjectsDialog extends StatelessWidget {
  const _TeacherSubjectsDialog({
    required this.controller,
    required this.course,
  });

  final TeacherCoursesController controller;
  final TeacherCourseItem course;

  Future<void> _openSubjectForm(
    BuildContext context, {
    CourseSubjectItem? existing,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _SubjectFormDialog(
        existing: existing,
        initialSortOrder:
            existing?.sortOrder ?? (controller.subjects.length + 1),
        onSubmit: (input) async {
          if (existing == null) {
            return controller.createSubject(course.courseId, input);
          }
          return controller.updateSubject(
            course.courseId,
            existing.subjectId,
            input,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final subjects = controller.subjects;
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text('${course.code} · Subjects'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520, maxHeight: 420),
            child: controller.isLoadingSubjects
                ? const SizedBox(
                    height: 140,
                    child: LoadingStateView(
                      message: 'Loading course subjects...',
                      compact: true,
                    ),
                  )
                : controller.subjectsError != null
                ? ErrorStateView(
                    message: controller.subjectsError!,
                    onRetry: () => controller.loadSubjects(course),
                  )
                : subjects.isEmpty
                ? const EmptyStateView(
                    icon: Icons.topic_outlined,
                    title: 'No subjects yet',
                    message:
                        'Add syllabus modules or subjects to organize this course.',
                  )
                : SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 0; i < subjects.length; i++) ...[
                          if (i > 0) Divider(color: colors.border, height: 1),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              '${subjects[i].sortOrder}. ${subjects[i].code} · ${subjects[i].title}',
                              style: context.textStyles.titleSmall,
                            ),
                            subtitle: subjects[i].description != null
                                ? Text(
                                    subjects[i].description!,
                                    style: context.textStyles.bodySmall,
                                  )
                                : null,
                            trailing: IconButton(
                              key: ValueKey(
                                'teacher_subject_edit_${subjects[i].subjectId}',
                              ),
                              tooltip: 'Edit subject',
                              onPressed: () => _openSubjectForm(
                                context,
                                existing: subjects[i],
                              ),
                              icon: const Icon(Icons.edit_outlined, size: 18),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            FilledButton.icon(
              key: const ValueKey('teacher_add_subject_button'),
              onPressed: controller.isLoadingSubjects
                  ? null
                  : () => _openSubjectForm(context),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add Subject'),
            ),
          ],
        );
      },
    );
  }
}

class _SubjectFormDialog extends StatefulWidget {
  const _SubjectFormDialog({
    required this.initialSortOrder,
    required this.onSubmit,
    this.existing,
  });

  final int initialSortOrder;
  final CourseSubjectItem? existing;
  final Future<({CourseSubjectItem? subject, String? error})> Function(
    SubjectFormInput input,
  )
  onSubmit;

  @override
  State<_SubjectFormDialog> createState() => _SubjectFormDialogState();
}

class _SubjectFormDialogState extends State<_SubjectFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _sortOrderController;

  bool _isSaving = false;
  String? _serverError;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(text: widget.existing?.code ?? '');
    _titleController = TextEditingController(
      text: widget.existing?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existing?.description ?? '',
    );
    _sortOrderController = TextEditingController(
      text: '${widget.initialSortOrder}',
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _sortOrderController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
      _serverError = null;
    });

    final result = await widget.onSubmit(
      SubjectFormInput(
        code: _codeController.text,
        title: _titleController.text,
        description: _descriptionController.text,
        sortOrder: int.parse(_sortOrderController.text.trim()),
      ),
    );

    if (!mounted) return;
    if (result.error != null) {
      setState(() {
        _isSaving = false;
        _serverError = result.error;
      });
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isEdit = widget.existing != null;

    return AlertDialog(
      backgroundColor: colors.surface,
      title: Text(isEdit ? 'Edit Subject' : 'Add Subject'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_serverError != null) ...[
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Validation / Server Error',
                    message: _serverError!,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                TextFormField(
                  key: const ValueKey('subject_form_code_field'),
                  controller: _codeController,
                  enabled: !_isSaving,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Subject Code',
                    hintText: 'e.g. MOD1',
                  ),
                  validator: (value) => CourseInputValidator.validateCode(
                    value,
                    fieldName: 'Subject code',
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('subject_form_title_field'),
                  controller: _titleController,
                  enabled: !_isSaving,
                  decoration: const InputDecoration(
                    labelText: 'Subject Title',
                  ),
                  validator: CourseInputValidator.validateSubjectTitle,
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('subject_form_order_field'),
                  controller: _sortOrderController,
                  enabled: !_isSaving,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Sort Order',
                  ),
                  validator: CourseInputValidator.validateSortOrder,
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: const ValueKey('subject_form_description_field'),
                  controller: _descriptionController,
                  enabled: !_isSaving,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Description (Optional)',
                  ),
                  validator: CourseInputValidator.validateDescription,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('subject_form_submit_button'),
          onPressed: _isSaving ? null : _submit,
          child: Text(_isSaving ? 'Saving...' : (isEdit ? 'Save' : 'Add')),
        ),
      ],
    );
  }
}
