import 'package:flutter/foundation.dart';

import '../../domain/models/gamification_event.dart';
import '../../domain/models/gamification_profile.dart';
import '../../domain/repositories/gamification_repository.dart';

enum GamificationStatus { initial, loading, loaded, error }

/// State controller for the frontend-only student gamification feature.
class GamificationController extends ChangeNotifier {
  GamificationController({required GamificationRepository repository})
    : _repository = repository;

  final GamificationRepository _repository;

  GamificationStatus _status = GamificationStatus.initial;
  GamificationProfile? _profile;
  String? _errorMessage;
  bool _isDisposed = false;

  GamificationStatus get status => _status;
  GamificationProfile? get profile => _profile;
  String? get errorMessage => _errorMessage;

  bool get hasActiveListeners => hasListeners;

  Future<void> load() async {
    _status = GamificationStatus.loading;
    _errorMessage = null;
    _safeNotify();

    try {
      _profile = await _repository.getProfile();
      _status = GamificationStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _status = GamificationStatus.error;
    }
    _safeNotify();
  }

  /// Records a confirmed learning activity event.
  /// Duplicate event IDs are ignored by the repository.
  Future<void> recordActivity(GamificationEvent event) async {
    try {
      _profile = await _repository.recordActivity(event);
      _status = GamificationStatus.loaded;
      _safeNotify();
    } catch (e) {
      _errorMessage = e.toString();
      _safeNotify();
    }
  }

  Future<void> resetDemoData() async {
    _status = GamificationStatus.loading;
    _safeNotify();
    try {
      _profile = await _repository.resetDemoData();
      _status = GamificationStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _status = GamificationStatus.error;
    }
    _safeNotify();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _repository.dispose();
    super.dispose();
  }
}
