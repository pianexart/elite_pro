import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class UserProvider extends ChangeNotifier {
  final StorageService _storage;
  UserProfile? _profile;
  bool _isLoading = true;

  UserProvider(this._storage) {
    _loadProfile();
  }

  UserProfile get profile => _profile ?? UserProfile(id: const Uuid().v4());
  bool get isLoading => _isLoading;
  bool get isOnboarded => _profile?.isOnboarded ?? false;

  Future<void> _loadProfile() async {
    final json = _storage.loadJson('user_profile');
    if (json != null) {
      _profile = UserProfile.fromJson(json);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveProfile(UserProfile profile) async {
    _profile = profile;
    await _storage.saveJson('user_profile', profile.toJson());
    notifyListeners();
  }

  Future<void> completeOnboarding({
    required String name,
    required double bodyWeight,
    required double waistCircumference,
    required double avgSleep,
    required int weeklySteps,
    required int gutScore,
    required List<String> identityStatements,
  }) async {
    final p = UserProfile(
      id: _profile?.id ?? const Uuid().v4(),
      name: name,
      bodyWeightLbs: bodyWeight,
      waistCircumferenceInches: waistCircumference,
      avgSleepHours: avgSleep,
      weeklyStepCount: weeklySteps,
      gutSymptomScore: gutScore,
      identityStatements: identityStatements,
      programStartDate: DateTime.now(),
      isOnboarded: true,
    );
    await saveProfile(p);
  }

  Future<void> updateWeight(double weight) async {
    if (_profile == null) return;
    _profile!.bodyWeightLbs = weight;
    await _storage.saveJson('user_profile', _profile!.toJson());
    notifyListeners();
  }

  Future<void> updateWaist(double waist) async {
    if (_profile == null) return;
    _profile!.waistCircumferenceInches = waist;
    await _storage.saveJson('user_profile', _profile!.toJson());
    notifyListeners();
  }
}
