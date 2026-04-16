enum SupplementTiming {
  morningFasted,
  withMeal,
  postWorkout,
  eveningMeal,
  beforeBed,
}

class Supplement {
  final String name;
  final String dose;
  final SupplementTiming timing;
  final String benefit;
  final String grade; // A or B
  final bool isCore4;

  const Supplement({
    required this.name,
    required this.dose,
    required this.timing,
    required this.benefit,
    required this.grade,
    this.isCore4 = false,
  });

  String get timingLabel {
    switch (timing) {
      case SupplementTiming.morningFasted:
        return '5–7 AM (fasted)';
      case SupplementTiming.withMeal:
        return '7–8 AM (with food)';
      case SupplementTiming.postWorkout:
        return 'Post-workout (within 60 min)';
      case SupplementTiming.eveningMeal:
        return '6–7 PM (with dinner)';
      case SupplementTiming.beforeBed:
        return '9:00–9:30 PM';
    }
  }

  static List<Supplement> get fullStack => [
    const Supplement(
      name: 'L-Glutamine',
      dose: '5g',
      timing: SupplementTiming.morningFasted,
      benefit: 'Gut lining repair, immune function',
      grade: 'B',
    ),
    const Supplement(
      name: 'Electrolytes',
      dose: 'Na/K/Mg',
      timing: SupplementTiming.morningFasted,
      benefit: 'Morning hydration optimization',
      grade: 'A',
    ),
    const Supplement(
      name: 'Vitamin D3 + K2',
      dose: '5,000 IU + 100mcg',
      timing: SupplementTiming.withMeal,
      benefit: 'Immune, hormonal, calcium',
      grade: 'A',
      isCore4: true,
    ),
    const Supplement(
      name: 'Omega-3 EPA/DHA',
      dose: '3g combined',
      timing: SupplementTiming.withMeal,
      benefit: 'Anti-inflammation, brain health',
      grade: 'A',
      isCore4: true,
    ),
    const Supplement(
      name: 'Probiotic (Multi-Strain)',
      dose: '50 Billion CFU',
      timing: SupplementTiming.withMeal,
      benefit: 'Microbiome diversity, immunity',
      grade: 'B',
    ),
    const Supplement(
      name: 'Creatine Monohydrate',
      dose: '5g',
      timing: SupplementTiming.withMeal,
      benefit: 'Strength, cognition, muscle',
      grade: 'A',
      isCore4: true,
    ),
    const Supplement(
      name: 'Whey Protein Isolate',
      dose: '40g',
      timing: SupplementTiming.postWorkout,
      benefit: 'Muscle protein synthesis',
      grade: 'A',
    ),
    const Supplement(
      name: 'Ashwagandha KSM-66',
      dose: '600mg',
      timing: SupplementTiming.eveningMeal,
      benefit: 'Cortisol reduction, sleep',
      grade: 'B',
    ),
    const Supplement(
      name: 'Magnesium Glycinate',
      dose: '400mg',
      timing: SupplementTiming.beforeBed,
      benefit: 'Sleep, muscle recovery, cortisol',
      grade: 'A',
      isCore4: true,
    ),
    const Supplement(
      name: 'Apigenin',
      dose: '50mg',
      timing: SupplementTiming.beforeBed,
      benefit: 'GABA-A receptor, sleep onset',
      grade: 'B',
    ),
    const Supplement(
      name: 'L-Theanine',
      dose: '200mg',
      timing: SupplementTiming.beforeBed,
      benefit: 'Alpha-waves, sleep anxiety',
      grade: 'B',
    ),
    const Supplement(
      name: 'L-Glutamine (PM)',
      dose: '5g',
      timing: SupplementTiming.beforeBed,
      benefit: 'Overnight gut repair',
      grade: 'B',
    ),
  ];
}
