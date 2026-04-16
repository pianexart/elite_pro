import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/daily_log.dart';
import '../services/storage_service.dart';

class DailyLogProvider extends ChangeNotifier {
  final StorageService _storage;
  DailyLog? _todayLog;
  List<DailyLog> _weekLogs = [];
  int _currentStreak = 0;

  DailyLogProvider(this._storage) {
    _loadToday();
  }

  DailyLog get todayLog =>
      _todayLog ?? DailyLog(id: const Uuid().v4(), date: DateTime.now());

  List<DailyLog> get weekLogs => _weekLogs;
  int get currentStreak => _currentStreak;

  Future<void> _loadToday() async {
    final today = _dateKey(DateTime.now());
    final rows = await _storage.query(
      'daily_logs',
      where: 'date = ?',
      whereArgs: [today],
    );
    if (rows.isNotEmpty) {
      _todayLog = DailyLog.fromJson(rows.first);
    } else {
      _todayLog = DailyLog(id: const Uuid().v4(), date: DateTime.now());
    }
    await _loadWeek();
    _calculateStreak();
    notifyListeners();
  }

  Future<void> _loadWeek() async {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final rows = await _storage.query(
      'daily_logs',
      where: 'date >= ?',
      whereArgs: [_dateKey(weekStart)],
      orderBy: 'date ASC',
    );
    _weekLogs = rows.map((r) => DailyLog.fromJson(r)).toList();
  }

  void _calculateStreak() {
    _currentStreak = 0;
    final now = DateTime.now();
    for (int i = 0; i < 365; i++) {
      final day = now.subtract(Duration(days: i));
      final log = _weekLogs
          .where((l) => _dateKey(l.date) == _dateKey(day))
          .firstOrNull;
      if (log != null && log.dailyScore >= 5) {
        _currentStreak++;
      } else if (i > 0) {
        break;
      }
    }
  }

  Future<void> toggleCompliance(String field) async {
    final log = todayLog;
    switch (field) {
      case 'sleptWell':
        log.sleptWell = !log.sleptWell;
        break;
      case 'hitProteinTarget':
        log.hitProteinTarget = !log.hitProteinTarget;
        break;
      case 'completedTraining':
        log.completedTraining = !log.completedTraining;
        break;
      case 'hit8kSteps':
        log.hit8kSteps = !log.hit8kSteps;
        break;
      case 'followedWindDown':
        log.followedWindDown = !log.followedWindDown;
        break;
      case 'tookGutSupplements':
        log.tookGutSupplements = !log.tookGutSupplements;
        break;
      case 'maintainedFast':
        log.maintainedFast = !log.maintainedFast;
        break;
      case 'didJournaling':
        log.didJournaling = !log.didJournaling;
        break;
    }
    await _saveTodayLog(log);
  }

  Future<void> updateWater(int oz) async {
    final log = todayLog;
    log.waterOzConsumed = oz;
    await _saveTodayLog(log);
  }

  Future<void> updateSteps(int steps) async {
    final log = todayLog;
    log.stepsToday = steps;
    log.hit8kSteps = steps >= 8000;
    await _saveTodayLog(log);
  }

  Future<void> _saveTodayLog(DailyLog log) async {
    _todayLog = log;
    final data = log.toJson();
    data['date'] = _dateKey(log.date);
    await _storage.insert('daily_logs', data);
    await _loadWeek();
    _calculateStreak();
    notifyListeners();
  }

  Future<List<DailyLog>> getLogsForRange(DateTime start, DateTime end) async {
    final rows = await _storage.query(
      'daily_logs',
      where: 'date >= ? AND date <= ?',
      whereArgs: [_dateKey(start), _dateKey(end)],
      orderBy: 'date ASC',
    );
    return rows.map((r) => DailyLog.fromJson(r)).toList();
  }

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
