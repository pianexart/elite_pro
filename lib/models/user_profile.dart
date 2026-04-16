class UserProfile {
  final String id;
  String name;
  double bodyWeightLbs;
  double waistCircumferenceInches;
  double? bodyFatPercent;
  double avgSleepHours;
  int weeklyStepCount;
  int gutSymptomScore; // IBS-SSS 0-500
  List<String> identityStatements;
  DateTime programStartDate;
  bool isOnboarded;

  UserProfile({
    required this.id,
    this.name = '',
    this.bodyWeightLbs = 185,
    this.waistCircumferenceInches = 36,
    this.bodyFatPercent,
    this.avgSleepHours = 6,
    this.weeklyStepCount = 30000,
    this.gutSymptomScore = 200,
    this.identityStatements = const [],
    DateTime? programStartDate,
    this.isOnboarded = false,
  }) : programStartDate = programStartDate ?? DateTime.now();

  // Calculated properties from the PDF system
  double get dailyWaterOz => bodyWeightLbs / 2;
  double get dailyWaterLiters => dailyWaterOz * 0.0296;
  double get dailyProteinGrams => bodyWeightLbs * 0.8;
  int get trainingDayCalories => (bodyWeightLbs * 13).round(); // ~2400-2600
  int get restDayCalories => (bodyWeightLbs * 11).round(); // ~2000-2200

  int get currentWeek {
    final daysSinceStart = DateTime.now().difference(programStartDate).inDays;
    return (daysSinceStart ~/ 7) + 1;
  }

  int get currentPhase {
    final week = currentWeek;
    if (week <= 4) return 1;
    if (week <= 8) return 2;
    if (week <= 12) return 3;
    return 4;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'bodyWeightLbs': bodyWeightLbs,
    'waistCircumferenceInches': waistCircumferenceInches,
    'bodyFatPercent': bodyFatPercent,
    'avgSleepHours': avgSleepHours,
    'weeklyStepCount': weeklyStepCount,
    'gutSymptomScore': gutSymptomScore,
    'identityStatements': identityStatements,
    'programStartDate': programStartDate.toIso8601String(),
    'isOnboarded': isOnboarded,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    bodyWeightLbs: (json['bodyWeightLbs'] ?? 185).toDouble(),
    waistCircumferenceInches: (json['waistCircumferenceInches'] ?? 36)
        .toDouble(),
    bodyFatPercent: json['bodyFatPercent']?.toDouble(),
    avgSleepHours: (json['avgSleepHours'] ?? 6).toDouble(),
    weeklyStepCount: json['weeklyStepCount'] ?? 30000,
    gutSymptomScore: json['gutSymptomScore'] ?? 200,
    identityStatements: List<String>.from(json['identityStatements'] ?? []),
    programStartDate: json['programStartDate'] != null
        ? DateTime.parse(json['programStartDate'])
        : DateTime.now(),
    isOnboarded: json['isOnboarded'] ?? false,
  );
}
