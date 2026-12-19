import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'package:learnpulse_client/learnpulse_client.dart';

import 'client.dart';
import 'core/responsive/responsive_layout.dart';
import 'core/routing/app_route.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_spacing.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/assessments/data/repositories/mock_assessments_repository.dart';
import 'features/assessments/data/repositories/serverpod_assessments_repository.dart';
import 'features/assessments/domain/repositories/assessments_repository.dart';
import 'features/assessments/presentation/controllers/student_assessments_controller.dart';
import 'features/assessments/presentation/controllers/teacher_assessments_controller.dart';
import 'features/assessments/presentation/screens/student_assessments_screen.dart';
import 'features/assessments/presentation/screens/teacher_assessments_screen.dart';
import 'features/authentication/data/auth_gateway.dart';
import 'features/authentication/presentation/auth_controller.dart';
import 'features/authentication/presentation/auth_screen.dart';
import 'features/authentication/presentation/onboarding_screen.dart';
import 'features/courses/data/repositories/mock_courses_repository.dart';
import 'features/courses/data/repositories/serverpod_courses_repository.dart';
import 'features/courses/domain/repositories/courses_repository.dart';
import 'features/gamification/data/repositories/local_gamification_repository.dart';
import 'features/gamification/presentation/controllers/gamification_controller.dart';
import 'features/courses/presentation/controllers/student_courses_controller.dart';
import 'features/courses/presentation/controllers/teacher_courses_controller.dart';
import 'features/courses/presentation/screens/student_courses_screen.dart';
import 'features/courses/presentation/screens/teacher_courses_screen.dart';
import 'features/student_dashboard/data/repositories/mock_student_dashboard_repository.dart';
import 'features/student_dashboard/data/repositories/serverpod_student_dashboard_repository.dart';
import 'features/student_dashboard/domain/repositories/student_dashboard_repository.dart';
import 'features/materials/data/repositories/mock_materials_repository.dart';
import 'features/materials/data/repositories/serverpod_materials_repository.dart';
import 'features/materials/domain/repositories/materials_repository.dart';
import 'features/materials/presentation/controllers/student_materials_controller.dart';
import 'features/materials/presentation/controllers/teacher_materials_controller.dart';
import 'features/materials/presentation/screens/student_materials_screen.dart';
import 'features/materials/presentation/screens/teacher_materials_screen.dart';
import 'features/recovery/data/repositories/mock_recovery_repository.dart';
import 'features/recovery/data/repositories/serverpod_recovery_repository.dart';
import 'features/recovery/domain/repositories/recovery_repository.dart';
import 'features/recovery/presentation/controllers/student_recovery_controller.dart';
import 'features/recovery/presentation/controllers/teacher_recovery_controller.dart';
import 'features/recovery/presentation/screens/student_recovery_screen.dart';
import 'features/recovery/presentation/screens/teacher_recovery_screen.dart';
import 'features/student_dashboard/presentation/controllers/student_dashboard_controller.dart';
import 'features/student_dashboard/presentation/screens/student_dashboard_screen.dart';
import 'features/teacher_dashboard/data/repositories/mock_teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/domain/repositories/teacher_dashboard_repository.dart';
import 'features/teacher_dashboard/presentation/controllers/teacher_dashboard_controller.dart';
import 'features/teacher_dashboard/presentation/screens/teacher_dashboard_screen.dart';
import 'shared/layouts/app_shell.dart';
import 'shared/states/error_state_view.dart';
import 'shared/states/loading_state_view.dart';
import 'shared/states/status_banner.dart';
import 'shared/widgets/app_card.dart';
import 'shared/widgets/foundation_placeholder_page.dart';

const bool _useServerpodAssessments = bool.fromEnvironment(
  'USE_SERVERPOD_ASSESSMENTS',
);

const bool _useServerpodRecovery = bool.fromEnvironment(
  'USE_SERVERPOD_RECOVERY',
);

const bool _allowDemoPreview = bool.fromEnvironment('ALLOW_DEMO_PREVIEW');

/// Root LearnPulse Flutter Web application.
class LearnPulseApp extends StatefulWidget {
  const LearnPulseApp({
    super.key,
    this.router,
    this.themeController,
    this.authController,
    this.studentDashboardRepository,
    this.studentDashboardController,
    this.teacherDashboardRepository,
    this.teacherDashboardController,
    this.materialsRepository,
    this.teacherMaterialsController,
    this.studentMaterialsController,
    this.assessmentsRepository,
    this.teacherAssessmentsController,
    this.studentAssessmentsController,
    this.recoveryRepository,
    this.studentRecoveryController,
    this.teacherRecoveryController,
    this.coursesRepository,
    this.studentCoursesController,
    this.teacherCoursesController,
    this.allowDemoPreview = _allowDemoPreview,
  });

  final AppRouter? router;
  final ThemeController? themeController;
  final AuthController? authController;
  final StudentDashboardRepository? studentDashboardRepository;
  final StudentDashboardController? studentDashboardController;
  final TeacherDashboardRepository? teacherDashboardRepository;
  final TeacherDashboardController? teacherDashboardController;
  final MaterialsRepository? materialsRepository;
  final TeacherMaterialsController? teacherMaterialsController;
  final StudentMaterialsController? studentMaterialsController;
  final AssessmentsRepository? assessmentsRepository;
  final TeacherAssessmentsController? teacherAssessmentsController;
  final StudentAssessmentsController? studentAssessmentsController;
  final RecoveryRepository? recoveryRepository;
  final StudentRecoveryController? studentRecoveryController;
  final TeacherRecoveryController? teacherRecoveryController;
  final CoursesRepository? coursesRepository;
  final StudentCoursesController? studentCoursesController;
  final TeacherCoursesController? teacherCoursesController;
  final bool allowDemoPreview;

  @override
  State<LearnPulseApp> createState() => _LearnPulseAppState();
}

class _LearnPulseAppState extends State<LearnPulseApp> {
  late final AppRouter _router;
  late final ThemeController _themeController;
  late final AuthController _authController;
  StudentDashboardController? _prodStudentDashboardController;
  StudentDashboardController? _demoStudentDashboardController;
  TeacherDashboardController? _prodTeacherDashboardController;
  TeacherDashboardController? _demoTeacherDashboardController;
  MaterialsRepository? _prodMaterialsRepository;
  MaterialsRepository? _demoMaterialsRepository;
  TeacherMaterialsController? _prodTeacherMaterialsController;
  TeacherMaterialsController? _demoTeacherMaterialsController;
  StudentMaterialsController? _prodStudentMaterialsController;
  StudentMaterialsController? _demoStudentMaterialsController;
  late final TeacherAssessmentsController _teacherAssessmentsController;
  late final StudentAssessmentsController _studentAssessmentsController;
  late final StudentRecoveryController _studentRecoveryController;
  late final TeacherRecoveryController _teacherRecoveryController;
  late final GamificationController _gamificationController =
      GamificationController(repository: LocalGamificationRepository());
  StudentCoursesController? _prodStudentCoursesController;
  TeacherCoursesController? _prodTeacherCoursesController;
  StudentCoursesController? _demoStudentCoursesController;
  TeacherCoursesController? _demoTeacherCoursesController;
  final List<ChangeNotifier> _retiredControllers = [];
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  bool _wasInWorkspace = false;
  bool _wasOfflinePreview = false;
  String? _activeAuthUserId;
  AppRole? _activeVerifiedRole;

  late final bool _ownsRouter;
  late final bool _ownsThemeController;
  late final bool _ownsAuthController;
  late final bool _ownsDashboardController;
  late final bool _ownsTeacherDashboardController;
  late final bool _ownsTeacherMaterialsController;
  late final bool _ownsStudentMaterialsController;
  late final bool _ownsTeacherAssessmentsController;
  late final bool _ownsStudentAssessmentsController;
  late final bool _ownsStudentRecoveryController;
  late final bool _ownsTeacherRecoveryController;
  late final bool _ownsStudentCoursesController;
  late final bool _ownsTeacherCoursesController;

  bool _isDemoPreviewActive = false;

  @override
  void initState() {
    super.initState();
    _ownsRouter = widget.router == null;
    _ownsThemeController = widget.themeController == null;
    _ownsAuthController = widget.authController == null;
    _ownsDashboardController = widget.studentDashboardController == null;
    _ownsTeacherDashboardController = widget.teacherDashboardController == null;
    _ownsTeacherMaterialsController = widget.teacherMaterialsController == null;
    _ownsStudentMaterialsController = widget.studentMaterialsController == null;
    _ownsTeacherAssessmentsController =
        widget.teacherAssessmentsController == null;
    _ownsStudentAssessmentsController =
        widget.studentAssessmentsController == null;
    _ownsStudentRecoveryController = widget.studentRecoveryController == null;
    _ownsTeacherRecoveryController = widget.teacherRecoveryController == null;
    _ownsStudentCoursesController = widget.studentCoursesController == null;
    _ownsTeacherCoursesController = widget.teacherCoursesController == null;

    _router = widget.router ?? AppRouter();
    _themeController = widget.themeController ?? ThemeController();
    _authController =
        widget.authController ??
        AuthController(gateway: ServerpodAuthGateway(client));

    final assessmentsRepository =
        widget.assessmentsRepository ??
        (_useServerpodAssessments
            ? ServerpodAssessmentsRepository(client)
            : MockAssessmentsRepository());

    _teacherAssessmentsController =
        widget.teacherAssessmentsController ??
        TeacherAssessmentsController(repository: assessmentsRepository);

    _studentAssessmentsController =
        widget.studentAssessmentsController ??
        StudentAssessmentsController(repository: assessmentsRepository);

    final recoveryRepository =
        widget.recoveryRepository ??
        (_useServerpodRecovery
            ? ServerpodRecoveryRepository(client)
            : MockRecoveryRepository(
                assessmentsRepository: assessmentsRepository,
              ));

    _studentRecoveryController =
        widget.studentRecoveryController ??
        StudentRecoveryController(repository: recoveryRepository);

    _teacherRecoveryController =
        widget.teacherRecoveryController ??
        TeacherRecoveryController(repository: recoveryRepository);

    if (!_authController.isInitialized) {
      unawaited(_authController.initialize());
    } else if (_authController.isAuthenticated &&
        _authController.currentUserState == null &&
        !_authController.isLoadingUserState) {
      unawaited(_authController.refreshCurrentUserState());
    }
    _authController.addListener(_syncRouterWithAuth);
    _syncRouterWithAuth(notify: false);
  }

  void _syncRouterWithAuth({bool notify = true}) {
    final isAuthenticated = _authController.isAuthenticated;
    final isOfflinePreview = !isAuthenticated && _isDemoPreviewActive;
    final currentUserId = isAuthenticated
        ? _authController.currentAuthInfo?.authUserId.toString()
        : null;
    final verifiedRole = _authController.verifiedRole;
    final nowInWorkspace = isAuthenticated || isOfflinePreview;

    final leftWorkspace = _wasInWorkspace && !nowInWorkspace;
    final switchedDemoMode = _wasOfflinePreview != isOfflinePreview;
    final userChanged =
        _activeAuthUserId != null &&
        currentUserId != null &&
        _activeAuthUserId != currentUserId;
    final roleChanged =
        _activeVerifiedRole != null &&
        verifiedRole != null &&
        _activeVerifiedRole != verifiedRole;

    if (leftWorkspace || switchedDemoMode || userChanged || roleChanged) {
      _popProtectedRoutesToRoot();
      _invalidateWorkspaceControllers(
        clearProd:
            leftWorkspace || switchedDemoMode || userChanged || roleChanged,
        clearDemo: leftWorkspace || switchedDemoMode,
      );
    }

    _wasInWorkspace = nowInWorkspace;
    _wasOfflinePreview = isOfflinePreview;
    _activeAuthUserId = currentUserId;
    _activeVerifiedRole = isAuthenticated ? verifiedRole : null;

    _router.syncForAuthState(
      isOfflinePreview: isOfflinePreview,
      verifiedRole: verifiedRole,
      notify: notify,
    );
  }

  void _popProtectedRoutesToRoot() {
    final nav = _navigatorKey.currentState;
    if (nav != null && nav.canPop()) {
      nav.popUntil((route) => route.isFirst);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final postFrameNav = _navigatorKey.currentState;
      if (postFrameNav != null && postFrameNav.canPop()) {
        postFrameNav.popUntil((route) => route.isFirst);
      }
      _flushRetiredControllers();
    });
  }

  void _invalidateWorkspaceControllers({
    required bool clearProd,
    required bool clearDemo,
  }) {
    if (clearProd) {
      if (_ownsDashboardController && _prodStudentDashboardController != null) {
        _retiredControllers.add(_prodStudentDashboardController!);
      }
      _prodStudentDashboardController = null;

      if (_ownsTeacherDashboardController &&
          _prodTeacherDashboardController != null) {
        _retiredControllers.add(_prodTeacherDashboardController!);
      }
      _prodTeacherDashboardController = null;

      if (_ownsTeacherMaterialsController &&
          _prodTeacherMaterialsController != null) {
        _retiredControllers.add(_prodTeacherMaterialsController!);
      }
      _prodTeacherMaterialsController = null;

      if (_ownsStudentMaterialsController &&
          _prodStudentMaterialsController != null) {
        _retiredControllers.add(_prodStudentMaterialsController!);
      }
      _prodStudentMaterialsController = null;
      _prodMaterialsRepository = null;

      if (_ownsStudentCoursesController &&
          _prodStudentCoursesController != null) {
        _retiredControllers.add(_prodStudentCoursesController!);
      }
      _prodStudentCoursesController = null;

      if (_ownsTeacherCoursesController &&
          _prodTeacherCoursesController != null) {
        _retiredControllers.add(_prodTeacherCoursesController!);
      }
      _prodTeacherCoursesController = null;
    }

    if (clearDemo) {
      if (_ownsDashboardController && _demoStudentDashboardController != null) {
        _retiredControllers.add(_demoStudentDashboardController!);
      }
      _demoStudentDashboardController = null;

      if (_ownsTeacherDashboardController &&
          _demoTeacherDashboardController != null) {
        _retiredControllers.add(_demoTeacherDashboardController!);
      }
      _demoTeacherDashboardController = null;

      if (_ownsTeacherMaterialsController &&
          _demoTeacherMaterialsController != null) {
        _retiredControllers.add(_demoTeacherMaterialsController!);
      }
      _demoTeacherMaterialsController = null;

      if (_ownsStudentMaterialsController &&
          _demoStudentMaterialsController != null) {
        _retiredControllers.add(_demoStudentMaterialsController!);
      }
      _demoStudentMaterialsController = null;
      _demoMaterialsRepository = null;

      if (_ownsStudentCoursesController &&
          _demoStudentCoursesController != null) {
        _retiredControllers.add(_demoStudentCoursesController!);
      }
      _demoStudentCoursesController = null;

      if (_ownsTeacherCoursesController &&
          _demoTeacherCoursesController != null) {
        _retiredControllers.add(_demoTeacherCoursesController!);
      }
      _demoTeacherCoursesController = null;
    }

    _flushRetiredControllers();
  }

  void _flushRetiredControllers() {
    if (_retiredControllers.isEmpty) return;
    _retiredControllers.removeWhere((controller) {
      final isAttached = switch (controller) {
        StudentDashboardController c => c.hasActiveListeners,
        TeacherDashboardController c => c.hasActiveListeners,
        TeacherMaterialsController c => c.hasActiveListeners,
        StudentMaterialsController c => c.hasActiveListeners,
        StudentCoursesController c => c.hasActiveListeners,
        TeacherCoursesController c => c.hasActiveListeners,
        _ => false,
      };
      if (isAttached) {
        return false;
      }
      controller.dispose();
      return true;
    });
  }

  @override
  void dispose() {
    _authController.removeListener(_syncRouterWithAuth);
    _gamificationController.dispose();
    if (_ownsRouter) {
      _router.dispose();
    }
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    if (_ownsAuthController) {
      _authController.dispose();
    }
    if (_ownsDashboardController) {
      _prodStudentDashboardController?.dispose();
      _demoStudentDashboardController?.dispose();
    }
    if (_ownsTeacherDashboardController) {
      _prodTeacherDashboardController?.dispose();
      _demoTeacherDashboardController?.dispose();
    }
    if (_ownsTeacherMaterialsController) {
      _prodTeacherMaterialsController?.dispose();
      _demoTeacherMaterialsController?.dispose();
    }
    if (_ownsStudentMaterialsController) {
      _prodStudentMaterialsController?.dispose();
      _demoStudentMaterialsController?.dispose();
    }
    if (_ownsTeacherAssessmentsController) {
      _teacherAssessmentsController.dispose();
    }
    if (_ownsStudentAssessmentsController) {
      _studentAssessmentsController.dispose();
    }
    if (_ownsStudentRecoveryController) {
      _studentRecoveryController.dispose();
    }
    if (_ownsTeacherRecoveryController) {
      _teacherRecoveryController.dispose();
    }
    if (_ownsStudentCoursesController) {
      _prodStudentCoursesController?.dispose();
      _demoStudentCoursesController?.dispose();
    }
    if (_ownsTeacherCoursesController) {
      _prodTeacherCoursesController?.dispose();
      _demoTeacherCoursesController?.dispose();
    }
    for (final controller in _retiredControllers) {
      controller.dispose();
    }
    _retiredControllers.clear();
    super.dispose();
  }

  void _enterDemoPreview() {
    if (!widget.allowDemoPreview) return;
    setState(() {
      _isDemoPreviewActive = true;
      _syncRouterWithAuth(notify: false);
    });
  }

  void _exitDemoPreview() {
    setState(() {
      _isDemoPreviewActive = false;
      _syncRouterWithAuth(notify: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        _router,
        _themeController,
        _authController,
      ]),
      builder: (context, _) {
        final isAuthenticated = _authController.isAuthenticated;
        final isOfflinePreview = !isAuthenticated && _isDemoPreviewActive;
        final showWorkspace = isAuthenticated || isOfflinePreview;

        Widget homeWidget;
        if (!showWorkspace) {
          homeWidget = AuthScreen(
            controller: _authController,
            themeController: _themeController,
            onPreviewWithoutBackend: widget.allowDemoPreview
                ? _enterDemoPreview
                : null,
          );
        } else if (isOfflinePreview) {
          homeWidget = AppShell(
            router: _router,
            themeController: _themeController,
            isAuthenticated: true,
            userLabel: 'Offline Demo Preview',
            signOutLabel: 'Exit Preview',
            onSignOut: _exitDemoPreview,
            body: _buildProtectedBody(
              context,
              isOfflinePreview: true,
            ),
          );
        } else if (_authController.currentUserState == null) {
          homeWidget = _RoleVerificationGateScreen(
            controller: _authController,
            themeController: _themeController,
          );
        } else if (_authController.verifiedRole == AppRole.admin) {
          homeWidget = _AdminRoleRestrictedScreen(
            controller: _authController,
            themeController: _themeController,
          );
        } else if (_authController.requiresOnboarding) {
          homeWidget = OnboardingScreen(
            controller: _authController,
            themeController: _themeController,
          );
        } else {
          homeWidget = AppShell(
            router: _router,
            themeController: _themeController,
            isAuthenticated: true,
            userLabel: _authController.accountDisplayLabel,
            signOutLabel: 'Sign out',
            onSignOut: _authController.isBusy ? null : _authController.signOut,
            body: _buildProtectedBody(
              context,
              isOfflinePreview: false,
            ),
          );
        }

        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: 'LearnPulse',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _themeController.themeMode,
          home: homeWidget,
        );
      },
    );
  }

  Widget _buildProtectedBody(
    BuildContext context, {
    required bool isOfflinePreview,
  }) {
    final currentRoute = _router.currentRoute;
    if (!isOfflinePreview && !_router.isRouteAllowed(currentRoute)) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: StatusBanner(
            tone: BannerTone.danger,
            title: 'Unauthorized Workspace Route',
            message:
                'Your server-verified role does not grant access to ${currentRoute.label}.',
          ),
        ),
      );
    }

    if (currentRoute == AppRoute.studentDashboard) {
      final dashboardController = _resolveStudentDashboardController(
        isOfflinePreview: isOfflinePreview,
      );
      return Builder(
        builder: (navContext) => StudentDashboardScreen(
          controller: dashboardController,
          gamificationController: _gamificationController,
          onNavigate: _router.goTo,
          authenticatedEmail: isOfflinePreview
              ? 'Offline Demo Preview (No Auth)'
              : _authController.signedInEmail,
          onToggleTheme: () => _themeController.setThemeMode(
            _themeController.themeMode == ThemeMode.dark
                ? ThemeMode.light
                : ThemeMode.dark,
          ),
          onSignOut: isOfflinePreview
              ? _exitDemoPreview
              : (_authController.isBusy ? null : _authController.signOut),
          onOpenCourseCatalog: () => _openStudentCoursesCatalog(
            navContext,
            isOfflinePreview: isOfflinePreview,
          ),
        ),
      );
    }

    if (_router.currentRoute == AppRoute.studentMaterials) {
      return StudentMaterialsScreen(
        controller: _resolveStudentMaterialsController(
          isOfflinePreview: isOfflinePreview,
        ),
      );
    }

    if (_router.currentRoute == AppRoute.studentAssessments) {
      return StudentAssessmentsScreen(
        controller: _studentAssessmentsController,
      );
    }

    if (_router.currentRoute == AppRoute.studentRecovery) {
      return StudentRecoveryScreen(
        controller: _studentRecoveryController,
        onNavigate: _router.goTo,
      );
    }

    if (_router.currentRoute == AppRoute.teacherDashboard) {
      final teacherDashboardController = _resolveTeacherDashboardController(
        isOfflinePreview: isOfflinePreview,
      );
      return Builder(
        builder: (navContext) => TeacherDashboardScreen(
          controller: teacherDashboardController,
          onNavigate: _router.goTo,
          authenticatedEmail: isOfflinePreview
              ? 'Offline Demo Preview (No Auth)'
              : _authController.signedInEmail,
          onToggleTheme: () => _themeController.setThemeMode(
            _themeController.themeMode == ThemeMode.dark
                ? ThemeMode.light
                : ThemeMode.dark,
          ),
          onSignOut: isOfflinePreview
              ? _exitDemoPreview
              : (_authController.isBusy ? null : _authController.signOut),
          onManageCourses: () => _openTeacherCourseManagement(
            navContext,
            isOfflinePreview: isOfflinePreview,
          ),
        ),
      );
    }

    if (_router.currentRoute == AppRoute.teacherMaterials) {
      return TeacherMaterialsScreen(
        controller: _resolveTeacherMaterialsController(
          isOfflinePreview: isOfflinePreview,
        ),
      );
    }

    if (_router.currentRoute == AppRoute.teacherAssessments) {
      return TeacherAssessmentsScreen(
        controller: _teacherAssessmentsController,
      );
    }

    if (_router.currentRoute == AppRoute.teacherRecovery) {
      return TeacherRecoveryScreen(controller: _teacherRecoveryController);
    }

    return FoundationPlaceholderPage(
      route: _router.currentRoute,
      onSwitchWorkspace: _router.setRole,
      accountLabel: isOfflinePreview
          ? 'Offline Demo Preview'
          : _authController.accountDisplayLabel,
    );
  }

  StudentDashboardController _resolveStudentDashboardController({
    required bool isOfflinePreview,
  }) {
    final override = widget.studentDashboardController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoStudentDashboardController ??= StudentDashboardController(
        repository: MockStudentDashboardRepository(),
      );
    }

    return _prodStudentDashboardController ??= StudentDashboardController(
      repository:
          widget.studentDashboardRepository ??
          ServerpodStudentDashboardRepository(
            client,
            onUnauthorized: _authController.handleSessionExpired,
            userIdProvider: () =>
                _authController.currentAuthInfo?.authUserId.toString(),
            emailProvider: () => _authController.signedInEmail,
          ),
    );
  }

  void _refreshActiveStudentDashboard({required bool isOfflinePreview}) {
    final activeController =
        widget.studentDashboardController ??
        (isOfflinePreview
            ? _demoStudentDashboardController
            : _prodStudentDashboardController);
    if (activeController != null &&
        activeController.status != StudentDashboardStatus.initial) {
      unawaited(activeController.load(refresh: true));
    }
  }

  TeacherDashboardController _resolveTeacherDashboardController({
    required bool isOfflinePreview,
  }) {
    final override = widget.teacherDashboardController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoTeacherDashboardController ??= TeacherDashboardController(
        repository: MockTeacherDashboardRepository(),
      );
    }

    return _prodTeacherDashboardController ??= TeacherDashboardController(
      repository:
          widget.teacherDashboardRepository ??
          ServerpodTeacherDashboardRepository(
            client,
            onUnauthorized: _authController.handleSessionExpired,
            displayNameProvider: () => _authController.accountDisplayLabel,
            emailProvider: () => _authController.signedInEmail,
          ),
    );
  }

  void _refreshActiveTeacherDashboard({required bool isOfflinePreview}) {
    final activeController =
        widget.teacherDashboardController ??
        (isOfflinePreview
            ? _demoTeacherDashboardController
            : _prodTeacherDashboardController);
    if (activeController != null &&
        activeController.status != TeacherDashboardStatus.initial) {
      unawaited(activeController.load(refresh: true));
    }
  }

  MaterialsRepository _resolveMaterialsRepository({
    required bool isOfflinePreview,
  }) {
    if (isOfflinePreview) {
      return _demoMaterialsRepository ??= MockMaterialsRepository();
    }
    return _prodMaterialsRepository ??=
        widget.materialsRepository ??
        ServerpodMaterialsRepository(
          client,
          onUnauthorized: _authController.handleSessionExpired,
        );
  }

  TeacherMaterialsController _resolveTeacherMaterialsController({
    required bool isOfflinePreview,
  }) {
    final override = widget.teacherMaterialsController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoTeacherMaterialsController ??= TeacherMaterialsController(
        repository: _resolveMaterialsRepository(isOfflinePreview: true),
      );
    }

    return _prodTeacherMaterialsController ??= TeacherMaterialsController(
      repository: _resolveMaterialsRepository(isOfflinePreview: false),
    );
  }

  StudentMaterialsController _resolveStudentMaterialsController({
    required bool isOfflinePreview,
  }) {
    final override = widget.studentMaterialsController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoStudentMaterialsController ??= StudentMaterialsController(
        repository: _resolveMaterialsRepository(isOfflinePreview: true),
      );
    }

    return _prodStudentMaterialsController ??= StudentMaterialsController(
      repository: _resolveMaterialsRepository(isOfflinePreview: false),
    );
  }

  StudentCoursesController _resolveStudentCoursesController({
    required bool isOfflinePreview,
  }) {
    final override = widget.studentCoursesController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoStudentCoursesController ??= StudentCoursesController(
        repository: MockCoursesRepository(),
        onCoursesChanged: () =>
            _refreshActiveStudentDashboard(isOfflinePreview: true),
      );
    }

    return _prodStudentCoursesController ??= StudentCoursesController(
      repository:
          widget.coursesRepository ??
          ServerpodCoursesRepository(
            client,
            onUnauthorized: _authController.handleSessionExpired,
          ),
      onCoursesChanged: () =>
          _refreshActiveStudentDashboard(isOfflinePreview: false),
    );
  }

  TeacherCoursesController _resolveTeacherCoursesController({
    required bool isOfflinePreview,
  }) {
    final override = widget.teacherCoursesController;
    if (override != null) return override;

    if (isOfflinePreview) {
      return _demoTeacherCoursesController ??= TeacherCoursesController(
        repository: MockCoursesRepository(),
      );
    }

    return _prodTeacherCoursesController ??= TeacherCoursesController(
      repository:
          widget.coursesRepository ??
          ServerpodCoursesRepository(
            client,
            onUnauthorized: _authController.handleSessionExpired,
          ),
    );
  }

  void _scheduleFlushRetiredControllers() {
    if (!mounted) return;
    _flushRetiredControllers();
    if (_retiredControllers.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _flushRetiredControllers();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    }
  }

  void _openStudentCoursesCatalog(
    BuildContext navContext, {
    required bool isOfflinePreview,
  }) {
    if (!isOfflinePreview && _authController.verifiedRole != AppRole.student) {
      return;
    }
    final controller = _resolveStudentCoursesController(
      isOfflinePreview: isOfflinePreview,
    );
    final route = MaterialPageRoute<void>(
      builder: (_) => StudentCoursesScreen(controller: controller),
    );
    Navigator.of(navContext).push(route);
    route.completed.whenComplete(() {
      _refreshActiveTeacherDashboard(isOfflinePreview: isOfflinePreview);
      _scheduleFlushRetiredControllers();
    });
  }

  void _openTeacherCourseManagement(
    BuildContext navContext, {
    required bool isOfflinePreview,
  }) {
    if (!isOfflinePreview && _authController.verifiedRole != AppRole.teacher) {
      return;
    }
    final controller = _resolveTeacherCoursesController(
      isOfflinePreview: isOfflinePreview,
    );
    final route = MaterialPageRoute<void>(
      builder: (_) => TeacherCoursesScreen(controller: controller),
    );
    Navigator.of(navContext).push(route);
    route.completed.whenComplete(() {
      _refreshActiveTeacherDashboard(isOfflinePreview: isOfflinePreview);
      _scheduleFlushRetiredControllers();
    });
  }
}

class _RoleVerificationGateScreen extends StatelessWidget {
  const _RoleVerificationGateScreen({
    required this.controller,
    required this.themeController,
  });

  final AuthController controller;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        elevation: 0,
        title: Text('LearnPulse', style: context.textStyles.titleLarge),
        actions: [
          TextButton.icon(
            onPressed: controller.isBusy ? null : controller.signOut,
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Sign out'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: PageContainer(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: AppCard(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: controller.userStateError != null
                  ? ErrorStateView(
                      title: 'Unable to verify account role',
                      message: controller.userStateError!,
                      retryLabel: 'Retry Verification',
                      onRetry: controller.refreshCurrentUserState,
                    )
                  : const LoadingStateView(
                      message:
                          'Verifying account role and onboarding status...',
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminRoleRestrictedScreen extends StatelessWidget {
  const _AdminRoleRestrictedScreen({
    required this.controller,
    required this.themeController,
  });

  final AuthController controller;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isDark = themeController.isDark(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        elevation: 0,
        title: Text('LearnPulse · Admin', style: context.textStyles.titleLarge),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
            onPressed: () => themeController.toggleBrightness(context),
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          TextButton.icon(
            onPressed: controller.isBusy ? null : controller.signOut,
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Sign out'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: PageContainer(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: AppCard(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const StatusBanner(
                    tone: BannerTone.warning,
                    title: 'Admin Workspace Not Enabled',
                    message:
                        'Your account has server-verified admin privileges. Admin accounts do not automatically inherit teacher or student permissions, and admin management portals are outside this workspace.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  OutlinedButton.icon(
                    onPressed: controller.isBusy ? null : controller.signOut,
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
