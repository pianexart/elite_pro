import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  late Database _db;
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      join(dbPath, 'elite_pro.db'),
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE daily_logs (
        id TEXT PRIMARY KEY,
        date TEXT NOT NULL,
        sleptWell INTEGER DEFAULT 0,
        hitProteinTarget INTEGER DEFAULT 0,
        completedTraining INTEGER DEFAULT 0,
        hit8kSteps INTEGER DEFAULT 0,
        followedWindDown INTEGER DEFAULT 0,
        tookGutSupplements INTEGER DEFAULT 0,
        maintainedFast INTEGER DEFAULT 0,
        didJournaling INTEGER DEFAULT 0,
        waterOzConsumed INTEGER DEFAULT 0,
        bodyWeightLbs REAL,
        stepsToday INTEGER DEFAULT 0,
        sleepHours REAL,
        sleepEfficiency REAL,
        notes TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE workout_sessions (
        id TEXT PRIMARY KEY,
        date TEXT NOT NULL,
        type TEXT NOT NULL,
        exercises TEXT NOT NULL,
        durationMinutes INTEGER DEFAULT 0,
        isComplete INTEGER DEFAULT 0,
        notes TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE exercise_logs (
        id TEXT PRIMARY KEY,
        sessionId TEXT NOT NULL,
        exerciseId TEXT NOT NULL,
        setNumber INTEGER NOT NULL,
        weight REAL DEFAULT 0,
        reps INTEGER DEFAULT 0,
        completed INTEGER DEFAULT 0,
        FOREIGN KEY (sessionId) REFERENCES workout_sessions(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE meals (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        mealType TEXT NOT NULL,
        calories INTEGER DEFAULT 0,
        proteinG INTEGER DEFAULT 0,
        carbsG INTEGER DEFAULT 0,
        fatG INTEGER DEFAULT 0,
        timestamp TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE weekly_reviews (
        id TEXT PRIMARY KEY,
        date TEXT NOT NULL,
        weekNumber INTEGER NOT NULL,
        moduleScores TEXT NOT NULL,
        lowestBehavior TEXT,
        implementationIntention TEXT,
        streakDays INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE gut_logs (
        id TEXT PRIMARY KEY,
        date TEXT NOT NULL,
        bloatingScore INTEGER DEFAULT 0,
        discomfortScore INTEGER DEFAULT 0,
        bristolType INTEGER DEFAULT 4,
        plantSpeciesCount INTEGER DEFAULT 0,
        fermentedFoodCount INTEGER DEFAULT 0,
        notes TEXT
      )
    ''');
  }

  // ── SharedPreferences (user profile, settings) ──

  Future<void> saveJson(String key, Map<String, dynamic> data) async {
    await _prefs.setString(key, jsonEncode(data));
  }

  Map<String, dynamic>? loadJson(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  bool loadBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  Future<void> saveInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  int loadInt(String key, {int defaultValue = 0}) {
    return _prefs.getInt(key) ?? defaultValue;
  }

  // ── SQLite CRUD helpers ──

  Future<int> insert(String table, Map<String, dynamic> data) async {
    return await _db.insert(
      table,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> update(
    String table,
    Map<String, dynamic> data, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    return await _db.update(table, data, where: where, whereArgs: whereArgs);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    return await _db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
    );
  }

  Future<int> delete(
    String table, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    return await _db.delete(table, where: where, whereArgs: whereArgs);
  }

  Future<List<Map<String, dynamic>>> rawQuery(
    String sql, [
    List<dynamic>? args,
  ]) async {
    return await _db.rawQuery(sql, args);
  }
}
