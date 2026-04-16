enum DayType { training, rest, highOutput, deload, refeed }

class MacroTargets {
  final int calories;
  final int proteinG;
  final int carbsG;
  final int fatG;
  final int fiberG;

  const MacroTargets({
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    this.fiberG = 37,
  });

  static MacroTargets forDayType(DayType type, double bodyWeightLbs) {
    switch (type) {
      case DayType.training:
        return MacroTargets(
          calories: (bodyWeightLbs * 13).round(),
          proteinG: (bodyWeightLbs * 0.8).round().clamp(180, 200),
          carbsG: 240,
          fatG: 75,
        );
      case DayType.rest:
        return MacroTargets(
          calories: (bodyWeightLbs * 11).round(),
          proteinG: (bodyWeightLbs * 0.8).round().clamp(180, 200),
          carbsG: 120,
          fatG: 92,
        );
      case DayType.highOutput:
        return MacroTargets(
          calories: (bodyWeightLbs * 14.5).round(),
          proteinG: (bodyWeightLbs * 0.85).round().clamp(190, 210),
          carbsG: 300,
          fatG: 70,
        );
      case DayType.deload:
        return MacroTargets(
          calories: (bodyWeightLbs * 11.8).round(),
          proteinG: (bodyWeightLbs * 0.75).round().clamp(170, 190),
          carbsG: 145,
          fatG: 85,
        );
      case DayType.refeed:
        return MacroTargets(
          calories: (bodyWeightLbs * 16.5).round(),
          proteinG: 185,
          carbsG: 400,
          fatG: 80,
        );
    }
  }
}

class MealEntry {
  final String id;
  final String name;
  final String mealType; // breakfast, lunch, dinner, snack
  final int calories;
  final int proteinG;
  final int carbsG;
  final int fatG;
  final DateTime timestamp;

  MealEntry({
    required this.id,
    required this.name,
    required this.mealType,
    this.calories = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'mealType': mealType,
    'calories': calories,
    'proteinG': proteinG,
    'carbsG': carbsG,
    'fatG': fatG,
    'timestamp': timestamp.toIso8601String(),
  };

  factory MealEntry.fromJson(Map<String, dynamic> json) => MealEntry(
    id: json['id'],
    name: json['name'],
    mealType: json['mealType'],
    calories: json['calories'] ?? 0,
    proteinG: json['proteinG'] ?? 0,
    carbsG: json['carbsG'] ?? 0,
    fatG: json['fatG'] ?? 0,
    timestamp: DateTime.parse(json['timestamp']),
  );
}

// Pre-built 7-day meal plan from the PDF
class MealPlanTemplates {
  static const List<Map<String, String>> weeklyPlan = [
    {
      'day': 'Monday',
      'type': 'Training',
      'breakfast':
          '4 whole eggs + 2 egg whites scrambled, 1 cup oats with berries, black coffee',
      'lunch':
          'Grilled chicken breast (6 oz), roasted broccoli (2 cups), 1 cup brown rice',
      'dinner': 'Salmon (6 oz), asparagus (2 cups), 1 medium sweet potato',
      'macros': '195g P / 2,520 kcal',
    },
    {
      'day': 'Tuesday',
      'type': 'Training',
      'breakfast':
          'Greek yogurt (1.5 cups) + 1 scoop whey + mixed berries + 1 tbsp almond butter',
      'lunch':
          'Ground turkey bowl (6 oz) with black beans, brown rice, salsa, avocado',
      'dinner':
          'Lean sirloin (5 oz), spinach salad (3 cups), olive oil dressing, red potato',
      'macros': '192g P / 2,480 kcal',
    },
    {
      'day': 'Wednesday',
      'type': 'Rest',
      'breakfast':
          '3 whole eggs + smoked salmon (3 oz) + sautéed kale, black coffee',
      'lunch':
          'Canned tuna (5 oz) + cucumber + celery + 2 tbsp hummus + mixed greens',
      'dinner':
          'Chicken thighs (5 oz), roasted zucchini + peppers (2 cups), mixed green salad',
      'macros': '182g P / 2,120 kcal',
    },
    {
      'day': 'Thursday',
      'type': 'Training',
      'breakfast':
          '4 egg white omelette + 1 whole egg + spinach + feta, 2 rice cakes with almond butter',
      'lunch':
          'Leftover sirloin on bed of arugula + roasted vegetables + balsamic',
      'dinner':
          'Shrimp stir-fry (8 oz), mixed vegetables, ½ cup quinoa, coconut aminos',
      'macros': '198g P / 2,540 kcal',
    },
    {
      'day': 'Friday',
      'type': 'Training',
      'breakfast':
          'Protein smoothie: 2 scoops whey, 1 banana, spinach, almond milk, chia seeds',
      'lunch':
          'Batch-cooked chicken (6 oz) + roasted veg from Sunday + ½ cup brown rice',
      'dinner':
          'Lean ground beef (5 oz) tacos in lettuce wraps with pico, black beans',
      'macros': '193g P / 2,500 kcal',
    },
    {
      'day': 'Saturday',
      'type': 'Refeed',
      'breakfast':
          'Whole grain French toast (2 slices) + 3 eggs + fresh berries',
      'lunch': 'Turkey club on sourdough, mixed greens, mustard',
      'dinner':
          '8 oz chicken or fish + white rice (1.5 cups) + vegetables + dessert',
      'macros': '185g P / 3,200 kcal',
    },
    {
      'day': 'Sunday',
      'type': 'Rest + Prep',
      'breakfast':
          'Protein overnight oats prepped, eggs boiled (batch cook morning)',
      'lunch': 'Hard-boiled eggs (3), Greek yogurt (1 cup), 1 oz nuts, apple',
      'dinner':
          'Slow-cooker chicken thighs, roasted root vegetables, green salad',
      'macros': '175g P / 2,050 kcal',
    },
  ];
}
