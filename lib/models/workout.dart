enum MuscleGroup { push, pull, lower, metabolic }

enum ExerciseCategory { compound, isolation, cardio, core }

class Exercise {
  final String id;
  final String name;
  final MuscleGroup muscleGroup;
  final ExerciseCategory category;
  final int sets;
  final String reps; // e.g. "6-8" or "15" or "60s"
  final String? notes;
  double? lastWeight;

  Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.category,
    required this.sets,
    required this.reps,
    this.notes,
    this.lastWeight,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'muscleGroup': muscleGroup.name,
    'category': category.name,
    'sets': sets,
    'reps': reps,
    'notes': notes,
    'lastWeight': lastWeight,
  };

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
    id: json['id'],
    name: json['name'],
    muscleGroup: MuscleGroup.values.byName(json['muscleGroup']),
    category: ExerciseCategory.values.byName(json['category']),
    sets: json['sets'],
    reps: json['reps'],
    notes: json['notes'],
    lastWeight: json['lastWeight']?.toDouble(),
  );
}

class ExerciseSet {
  final int setNumber;
  double weight;
  int reps;
  bool completed;

  ExerciseSet({
    required this.setNumber,
    this.weight = 0,
    this.reps = 0,
    this.completed = false,
  });
}

class WorkoutSession {
  final String id;
  final DateTime date;
  final MuscleGroup type;
  final List<Exercise> exercises;
  final int durationMinutes;
  bool isComplete;
  String? notes;

  WorkoutSession({
    required this.id,
    required this.date,
    required this.type,
    required this.exercises,
    this.durationMinutes = 0,
    this.isComplete = false,
    this.notes,
  });

  String get dayLabel {
    switch (type) {
      case MuscleGroup.push:
        return 'Day 1 — Push';
      case MuscleGroup.pull:
        return 'Day 2 — Pull';
      case MuscleGroup.lower:
        return 'Day 3 — Lower';
      case MuscleGroup.metabolic:
        return 'Day 4 — Metabolic';
    }
  }

  String get subtitle {
    switch (type) {
      case MuscleGroup.push:
        return 'Chest / Shoulders / Triceps';
      case MuscleGroup.pull:
        return 'Back / Biceps / Rear Delts';
      case MuscleGroup.lower:
        return 'Legs / Glutes / Core';
      case MuscleGroup.metabolic:
        return 'AMRAP Conditioning Circuit';
    }
  }

  int get estimatedMinutes {
    switch (type) {
      case MuscleGroup.push:
      case MuscleGroup.pull:
        return 45;
      case MuscleGroup.lower:
        return 50;
      case MuscleGroup.metabolic:
        return 30;
    }
  }
}

// Pre-built EPTS workout templates from the PDF
class WorkoutTemplates {
  static List<Exercise> get pushDay => [
    Exercise(
      id: 'p1',
      name: 'Barbell Bench Press',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '6-8',
    ),
    Exercise(
      id: 'p2',
      name: 'Overhead Press',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '8-10',
    ),
    Exercise(
      id: 'p3',
      name: 'Incline DB Press',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '10-12',
    ),
    Exercise(
      id: 'p4',
      name: 'Lateral Raises',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.isolation,
      sets: 3,
      reps: '15',
    ),
    Exercise(
      id: 'p5',
      name: 'Tricep Dips',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.isolation,
      sets: 3,
      reps: '12',
    ),
  ];

  static List<Exercise> get pullDay => [
    Exercise(
      id: 'pl1',
      name: 'Weighted Pull-Ups',
      muscleGroup: MuscleGroup.pull,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '6-8',
    ),
    Exercise(
      id: 'pl2',
      name: 'Barbell Row',
      muscleGroup: MuscleGroup.pull,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '8-10',
    ),
    Exercise(
      id: 'pl3',
      name: 'Cable Row',
      muscleGroup: MuscleGroup.pull,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '10-12',
    ),
    Exercise(
      id: 'pl4',
      name: 'Face Pulls',
      muscleGroup: MuscleGroup.pull,
      category: ExerciseCategory.isolation,
      sets: 3,
      reps: '15',
    ),
    Exercise(
      id: 'pl5',
      name: 'Hammer Curls',
      muscleGroup: MuscleGroup.pull,
      category: ExerciseCategory.isolation,
      sets: 3,
      reps: '12',
    ),
  ];

  static List<Exercise> get lowerDay => [
    Exercise(
      id: 'l1',
      name: 'Back Squat',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '6-8',
    ),
    Exercise(
      id: 'l2',
      name: 'Romanian Deadlift',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '10',
    ),
    Exercise(
      id: 'l3',
      name: 'Leg Press',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '12',
    ),
    Exercise(
      id: 'l4',
      name: 'Bulgarian Split Squat',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 3,
      reps: '10',
    ),
    Exercise(
      id: 'l5',
      name: 'Plank Variations',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.core,
      sets: 3,
      reps: '60s',
    ),
  ];

  static List<Exercise> get metabolicDay => [
    Exercise(
      id: 'm1',
      name: 'KB Swings',
      muscleGroup: MuscleGroup.metabolic,
      category: ExerciseCategory.cardio,
      sets: 5,
      reps: '40s on/20s off',
    ),
    Exercise(
      id: 'm2',
      name: 'Battle Ropes',
      muscleGroup: MuscleGroup.metabolic,
      category: ExerciseCategory.cardio,
      sets: 5,
      reps: '40s on/20s off',
    ),
    Exercise(
      id: 'm3',
      name: 'Box Jumps',
      muscleGroup: MuscleGroup.metabolic,
      category: ExerciseCategory.cardio,
      sets: 5,
      reps: '40s on/20s off',
    ),
    Exercise(
      id: 'm4',
      name: 'TRX Rows',
      muscleGroup: MuscleGroup.metabolic,
      category: ExerciseCategory.cardio,
      sets: 5,
      reps: '40s on/20s off',
    ),
    Exercise(
      id: 'm5',
      name: 'Sprint Intervals',
      muscleGroup: MuscleGroup.metabolic,
      category: ExerciseCategory.cardio,
      sets: 5,
      reps: '40s on/20s off',
    ),
  ];

  static List<Exercise> get emergency20 => [
    Exercise(
      id: 'e1',
      name: 'Goblet Squat',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '45s on/15s off',
    ),
    Exercise(
      id: 'e2',
      name: 'Push-Ups',
      muscleGroup: MuscleGroup.push,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '45s on/15s off',
    ),
    Exercise(
      id: 'e3',
      name: 'Hip Hinge',
      muscleGroup: MuscleGroup.lower,
      category: ExerciseCategory.compound,
      sets: 4,
      reps: '45s on/15s off',
    ),
  ];
}
