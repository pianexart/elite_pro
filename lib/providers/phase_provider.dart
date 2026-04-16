import 'package:flutter/material.dart';
import '../models/phase.dart';
import '../services/storage_service.dart';

class PhaseProvider extends ChangeNotifier {
  final StorageService _storage;
  late List<ProgramPhase> _phases;
  int _currentPhase = 1;
  List<WeeklyReview> _reviews = [];

  PhaseProvider(this._storage) {
    _phases = ProgramPhase.allPhases;
    _currentPhase = _storage.loadInt('currentPhase', defaultValue: 1);
    _loadReviews();
  }

  List<ProgramPhase> get phases => _phases;
  int get currentPhaseNumber => _currentPhase;
  ProgramPhase get currentPhase => _phases[_currentPhase - 1];
  List<WeeklyReview> get reviews => _reviews;

  double get phaseProgress {
    final criteria = currentPhase.gateCriteria;
    final met = criteria.where((c) => c.isMet).length;
    return met / criteria.length;
  }

  Future<void> _loadReviews() async {
    final rows = await _storage.query(
      'weekly_reviews',
      orderBy: 'weekNumber DESC',
    );
    // Parse reviews from DB
    notifyListeners();
  }

  Future<void> toggleGateCriterion(int index, bool value) async {
    if (index < currentPhase.gateCriteria.length) {
      currentPhase.gateCriteria[index].isMet = value;
      notifyListeners();
    }
  }

  Future<bool> tryAdvancePhase() async {
    final metCount = currentPhase.gateCriteria.where((c) => c.isMet).length;
    final totalCount = currentPhase.gateCriteria.length;
    final passRate = metCount / totalCount;

    if (passRate >= 0.8 && _currentPhase < 4) {
      _currentPhase++;
      await _storage.saveInt('currentPhase', _currentPhase);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> saveWeeklyReview(WeeklyReview review) async {
    await _storage.insert('weekly_reviews', {
      'id': review.id,
      'date': review.date.toIso8601String(),
      'weekNumber': review.weekNumber,
      'moduleScores': review.moduleScores.toString(),
      'lowestBehavior': review.lowestBehavior,
      'implementationIntention': review.implementationIntention,
      'streakDays': review.streakDays,
    });
    _reviews.insert(0, review);
    notifyListeners();
  }
}
