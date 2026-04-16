class DailyLog {
  final String id;
  final DateTime date;
  bool sleptWell; // 7.5+ hrs
  bool hitProteinTarget;
  bool completedTraining;
  bool hit8kSteps;
  bool followedWindDown; // EESP
  bool tookGutSupplements;
  bool maintainedFast; // 14:10
  bool didJournaling;
  int waterOzConsumed;
  double? bodyWeightLbs;
  int stepsToday;
  double? sleepHours;
  double? sleepEfficiency;
  String? notes;

  DailyLog({
    required this.id,
    required this.date,
    this.sleptWell = false,
    this.hitProteinTarget = false,
    this.completedTraining = false,
    this.hit8kSteps = false,
    this.followedWindDown = false,
    this.tookGutSupplements = false,
    this.maintainedFast = false,
    this.didJournaling = false,
    this.waterOzConsumed = 0,
    this.bodyWeightLbs,
    this.stepsToday = 0,
    this.sleepHours,
    this.sleepEfficiency,
    this.notes,
  });

  int get dailyScore {
    int score = 0;
    if (sleptWell) score++;
    if (hitProteinTarget) score++;
    if (completedTraining) score++;
    if (hit8kSteps) score++;
    if (followedWindDown) score++;
    if (tookGutSupplements) score++;
    if (maintainedFast) score++;
    if (didJournaling) score++;
    return score;
  }

  int get maxScore => 8;

  double get completionPercent => dailyScore / maxScore;

  String get scoreLabel {
    if (dailyScore >= 7) return 'Elite';
    if (dailyScore >= 5) return 'Strong';
    if (dailyScore >= 3) return 'Moderate';
    return 'Needs Focus';
  }

  List<ComplianceItem> get complianceItems => [
    ComplianceItem('Sleep 7.5+ hrs', sleptWell, '😴', 6),
    ComplianceItem('Protein target', hitProteinTarget, '🥩', 2),
    ComplianceItem('Training session', completedTraining, '💪', 4),
    ComplianceItem('8,000+ steps', hit8kSteps, '🚶', 1),
    ComplianceItem('Wind-down protocol', followedWindDown, '🌙', 6),
    ComplianceItem('Gut supplements', tookGutSupplements, '💊', 3),
    ComplianceItem('14:10 fasting', maintainedFast, '⏰', 2),
    ComplianceItem('Journaling', didJournaling, '📝', 7),
  ];

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'sleptWell': sleptWell ? 1 : 0,
    'hitProteinTarget': hitProteinTarget ? 1 : 0,
    'completedTraining': completedTraining ? 1 : 0,
    'hit8kSteps': hit8kSteps ? 1 : 0,
    'followedWindDown': followedWindDown ? 1 : 0,
    'tookGutSupplements': tookGutSupplements ? 1 : 0,
    'maintainedFast': maintainedFast ? 1 : 0,
    'didJournaling': didJournaling ? 1 : 0,
    'waterOzConsumed': waterOzConsumed,
    'bodyWeightLbs': bodyWeightLbs,
    'stepsToday': stepsToday,
    'sleepHours': sleepHours,
    'sleepEfficiency': sleepEfficiency,
    'notes': notes,
  };

  factory DailyLog.fromJson(Map<String, dynamic> json) => DailyLog(
    id: json['id'],
    date: DateTime.parse(json['date']),
    sleptWell: json['sleptWell'] == 1,
    hitProteinTarget: json['hitProteinTarget'] == 1,
    completedTraining: json['completedTraining'] == 1,
    hit8kSteps: json['hit8kSteps'] == 1,
    followedWindDown: json['followedWindDown'] == 1,
    tookGutSupplements: json['tookGutSupplements'] == 1,
    maintainedFast: json['maintainedFast'] == 1,
    didJournaling: json['didJournaling'] == 1,
    waterOzConsumed: json['waterOzConsumed'] ?? 0,
    bodyWeightLbs: json['bodyWeightLbs']?.toDouble(),
    stepsToday: json['stepsToday'] ?? 0,
    sleepHours: json['sleepHours']?.toDouble(),
    sleepEfficiency: json['sleepEfficiency']?.toDouble(),
    notes: json['notes'],
  );
}

class ComplianceItem {
  final String label;
  final bool completed;
  final String emoji;
  final int moduleNumber;

  const ComplianceItem(
    this.label,
    this.completed,
    this.emoji,
    this.moduleNumber,
  );
}
