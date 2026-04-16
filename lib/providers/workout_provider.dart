import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/workout.dart';
import '../services/storage_service.dart';

class WorkoutProvider extends ChangeNotifier {
  final StorageService _storage;
  List<WorkoutSession> _sessions = [];
  WorkoutSession? _activeSession;
  Map<String, List<ExerciseSet>> _activeSets = {};
  int _elapsedSeconds = 0;

  WorkoutProvider(this._storage) {
    _loadSessions();
  }

  List<WorkoutSession> get sessions => _sessions;
  WorkoutSession? get activeSession => _activeSession;
  Map<String, List<ExerciseSet>> get activeSets => _activeSets;
  int get elapsedSeconds => _elapsedSeconds;

  MuscleGroup get todaysWorkout {
    final weekday = DateTime.now().weekday;
    switch (weekday) {
      case 1:
        return MuscleGroup.push;
      case 2:
        return MuscleGroup.pull;
      case 4:
        return MuscleGroup.lower;
      case 5:
        return MuscleGroup.metabolic;
      default:
        return MuscleGroup.push;
    }
  }

  bool get isDeloadWeek {
    final weekOfProgram = _storage.loadInt('currentWeek', defaultValue: 1);
    return weekOfProgram == 4 || weekOfProgram == 8;
  }

  Future<void> _loadSessions() async {
    final rows = await _storage.query(
      'workout_sessions',
      orderBy: 'date DESC',
      limit: 30,
    );
    _sessions = rows.map((r) {
      return WorkoutSession(
        id: r['id'] as String,
        date: DateTime.parse(r['date'] as String),
        type: MuscleGroup.values.byName(r['type'] as String),
        exercises: (jsonDecode(r['exercises'] as String) as List)
            .map((e) => Exercise.fromJson(e))
            .toList(),
        durationMinutes: r['durationMinutes'] as int,
        isComplete: r['isComplete'] == 1,
        notes: r['notes'] as String?,
      );
    }).toList();
    notifyListeners();
  }

  WorkoutSession startWorkout(MuscleGroup type) {
    List<Exercise> exercises;
    switch (type) {
      case MuscleGroup.push:
        exercises = WorkoutTemplates.pushDay;
        break;
      case MuscleGroup.pull:
        exercises = WorkoutTemplates.pullDay;
        break;
      case MuscleGroup.lower:
        exercises = WorkoutTemplates.lowerDay;
        break;
      case MuscleGroup.metabolic:
        exercises = WorkoutTemplates.metabolicDay;
        break;
    }

    _activeSession = WorkoutSession(
      id: const Uuid().v4(),
      date: DateTime.now(),
      type: type,
      exercises: exercises,
    );

    _activeSets = {};
    for (final ex in exercises) {
      _activeSets[ex.id] = List.generate(
        ex.sets,
        (i) => ExerciseSet(setNumber: i + 1, weight: ex.lastWeight ?? 0),
      );
    }
    _elapsedSeconds = 0;
    notifyListeners();
    return _activeSession!;
  }

  void updateSet(
    String exerciseId,
    int setIndex, {
    double? weight,
    int? reps,
    bool? completed,
  }) {
    final sets = _activeSets[exerciseId];
    if (sets == null || setIndex >= sets.length) return;
    if (weight != null) sets[setIndex].weight = weight;
    if (reps != null) sets[setIndex].reps = reps;
    if (completed != null) sets[setIndex].completed = completed;
    notifyListeners();
  }

  void updateElapsed(int seconds) {
    _elapsedSeconds = seconds;
    notifyListeners();
  }

  Future<void> completeWorkout() async {
    if (_activeSession == null) return;
    _activeSession!.isComplete = true;

    final data = {
      'id': _activeSession!.id,
      'date': _activeSession!.date.toIso8601String(),
      'type': _activeSession!.type.name,
      'exercises': jsonEncode(
        _activeSession!.exercises.map((e) => e.toJson()).toList(),
      ),
      'durationMinutes': (_elapsedSeconds / 60).round(),
      'isComplete': 1,
      'notes': _activeSession!.notes,
    };
    await _storage.insert('workout_sessions', data);

    // Save individual sets
    for (final entry in _activeSets.entries) {
      for (final set in entry.value) {
        await _storage.insert('exercise_logs', {
          'id': const Uuid().v4(),
          'sessionId': _activeSession!.id,
          'exerciseId': entry.key,
          'setNumber': set.setNumber,
          'weight': set.weight,
          'reps': set.reps,
          'completed': set.completed ? 1 : 0,
        });
      }
    }

    _sessions.insert(0, _activeSession!);
    _activeSession = null;
    _activeSets = {};
    notifyListeners();
  }

  int get thisWeekSessionCount {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    return _sessions
        .where((s) => s.date.isAfter(weekStart) && s.isComplete)
        .length;
  }

  double? getLastWeight(String exerciseId) {
    for (final session in _sessions) {
      for (final ex in session.exercises) {
        if (ex.id == exerciseId && ex.lastWeight != null) {
          return ex.lastWeight;
        }
      }
    }
    return null;
  }

  // Progressive overload: +3% (~5 lbs) every 2 weeks
  double suggestedWeight(String exerciseId) {
    final last = getLastWeight(exerciseId);
    if (last == null) return 0;
    return (last * 1.03).roundToDouble();
  }
}
