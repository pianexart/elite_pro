class ProgramPhase {
  final int number;
  final String name;
  final String subtitle;
  final int startWeek;
  final int endWeek;
  final List<String> focusAreas;
  final List<PhaseGateCriterion> gateCriteria;

  const ProgramPhase({
    required this.number,
    required this.name,
    required this.subtitle,
    required this.startWeek,
    required this.endWeek,
    required this.focusAreas,
    required this.gateCriteria,
  });

  static List<ProgramPhase> get allPhases => [
    ProgramPhase(
      number: 1,
      name: 'Foundation',
      subtitle: 'Time architecture, sleep protocol, baseline nutrition',
      startWeek: 1,
      endWeek: 4,
      focusAreas: [
        'Sleep Protocol',
        'Time Architecture',
        'Nutrition',
        'Movement',
        'Gut Health',
      ],
      gateCriteria: [
        PhaseGateCriterion('Sleep efficiency >80% for 14+ consecutive days'),
        PhaseGateCriterion('Protein target hit 6+/7 days for 3 weeks'),
        PhaseGateCriterion(
          '4 training sessions completed for 3 consecutive weeks',
        ),
        PhaseGateCriterion('WER score 7+/10 across 4+ behaviors'),
        PhaseGateCriterion('Gut symptom score reduced ≥25% from baseline'),
      ],
    ),
    ProgramPhase(
      number: 2,
      name: 'Acceleration',
      subtitle: 'Training system, gut repair, meal prep mastery',
      startWeek: 5,
      endWeek: 8,
      focusAreas: ['Training', 'Nutrition', 'Gut Health', 'Mindset'],
      gateCriteria: [
        PhaseGateCriterion('Sleep efficiency >85% for 14 consecutive days'),
        PhaseGateCriterion('Full carb periodization active 5+/7 days'),
        PhaseGateCriterion('Probiotic + gut supplement protocol 7/7 days'),
        PhaseGateCriterion('Body composition: waist −1.5" or body fat −2%'),
        PhaseGateCriterion('HRV trending upward over 4-week period'),
        PhaseGateCriterion('Restaurant protocol used 3+ times'),
      ],
    ),
    ProgramPhase(
      number: 3,
      name: 'Optimization',
      subtitle: 'Carb periodization, sleep metrics, microbiome rebalance',
      startWeek: 9,
      endWeek: 12,
      focusAreas: [
        'Advanced Carb Cycling',
        'HRV-Guided Training',
        'Gut Rebalance',
        'Sleep Refinement',
      ],
      gateCriteria: [
        PhaseGateCriterion('Sleep efficiency >88% for 21 consecutive days'),
        PhaseGateCriterion('Full EPTS split maintained 6+ consecutive weeks'),
        PhaseGateCriterion('WER score averaging 8+/10'),
        PhaseGateCriterion('Body composition: waist −3" or body fat −4% total'),
        PhaseGateCriterion('No Tier 1 behavior missed for 14 consecutive days'),
      ],
    ),
    ProgramPhase(
      number: 4,
      name: 'Elite Integration',
      subtitle:
          'Full protocol stack, performance testing, lifestyle automation',
      startWeek: 13,
      endWeek: 16,
      focusAreas: [
        'Full Protocol Stack',
        'Body Comp Assessment',
        'Performance Benchmark',
        'Maintenance Architecture',
      ],
      gateCriteria: [
        PhaseGateCriterion('12–20 lbs fat loss from baseline'),
        PhaseGateCriterion('HRV improved 20+ ms from baseline'),
        PhaseGateCriterion('Sleep efficiency consistently >88%'),
        PhaseGateCriterion('Gut symptom score reduced ≥70%'),
        PhaseGateCriterion('All protocols executing without active effort'),
      ],
    ),
  ];
}

class PhaseGateCriterion {
  final String description;
  bool isMet;

  PhaseGateCriterion(this.description, {this.isMet = false});
}

class WeeklyReview {
  final String id;
  final DateTime date;
  final int weekNumber;
  final Map<String, int> moduleScores; // module name -> 1-10
  String? lowestBehavior;
  String? implementationIntention;
  int streakDays;

  WeeklyReview({
    required this.id,
    required this.date,
    required this.weekNumber,
    required this.moduleScores,
    this.lowestBehavior,
    this.implementationIntention,
    this.streakDays = 0,
  });

  double get averageScore {
    if (moduleScores.isEmpty) return 0;
    return moduleScores.values.reduce((a, b) => a + b) / moduleScores.length;
  }

  int get totalScore => moduleScores.values.fold(0, (a, b) => a + b);

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'weekNumber': weekNumber,
    'moduleScores': moduleScores,
    'lowestBehavior': lowestBehavior,
    'implementationIntention': implementationIntention,
    'streakDays': streakDays,
  };
}
