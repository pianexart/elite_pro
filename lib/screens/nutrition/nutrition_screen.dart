import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../theme/app_colors.dart';
import '../../models/meal.dart';
import '../../providers/user_provider.dart';
import '../../providers/daily_log_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  DayType _dayType = DayType.training;

  @override
  void initState() {
    super.initState();
    final weekday = DateTime.now().weekday;
    if (weekday == 3 || weekday == 7) {
      _dayType = DayType.rest;
    } else if (weekday == 6) {
      _dayType = DayType.refeed;
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    final log = context.watch<DailyLogProvider>();
    final targets = MacroTargets.forDayType(_dayType, user.bodyWeightLbs);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Nutrition')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Day type selector
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: DayType.values.map((t) {
                  final selected = t == _dayType;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        t.name[0].toUpperCase() + t.name.substring(1),
                      ),
                      selected: selected,
                      selectedColor: AppColors.primary,
                      backgroundColor: AppColors.bgCard,
                      labelStyle: TextStyle(
                        color: selected
                            ? Colors.white
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _dayType = t),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Macro targets
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Today\u2019s Targets',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MacroRing(
                        'Calories',
                        targets.calories,
                        targets.calories,
                        '${targets.calories}',
                        AppColors.accent,
                      ),
                      _MacroRing(
                        'Protein',
                        targets.proteinG,
                        targets.proteinG,
                        '${targets.proteinG}g',
                        AppColors.pillarBody,
                      ),
                      _MacroRing(
                        'Carbs',
                        targets.carbsG,
                        targets.carbsG,
                        '${targets.carbsG}g',
                        AppColors.primary,
                      ),
                      _MacroRing(
                        'Fat',
                        targets.fatG,
                        targets.fatG,
                        '${targets.fatG}g',
                        AppColors.phase3,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Hydration
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Hydration',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        '${log.todayLog.waterOzConsumed} / ${user.dailyWaterOz.round()} oz',
                        style: TextStyle(
                          color: AppColors.info,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: (log.todayLog.waterOzConsumed / user.dailyWaterOz)
                        .clamp(0.0, 1.0),
                    backgroundColor: AppColors.bgInput,
                    valueColor: const AlwaysStoppedAnimation(AppColors.info),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [8, 12, 16, 24].map((oz) {
                      return ElevatedButton(
                        onPressed: () =>
                            log.updateWater(log.todayLog.waterOzConsumed + oz),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.info.withOpacity(0.15),
                          foregroundColor: AppColors.info,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          minimumSize: Size.zero,
                        ),
                        child: Text(
                          '+${oz}oz',
                          style: const TextStyle(fontSize: 13),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 3-Meal Satiety Stack
            const SectionHeader(title: '3-Meal Satiety Stack'),
            const SizedBox(height: 8),
            ...['Breakfast', 'Lunch', 'Dinner'].map((meal) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: EliteCard(
                  child: Row(
                    children: [
                      Icon(
                        meal == 'Breakfast'
                            ? Icons.wb_sunny
                            : meal == 'Lunch'
                            ? Icons.wb_cloudy
                            : Icons.nightlight,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              meal,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '40-50g protein + 2-3 cups veg + 1 fat source',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _MacroRing extends StatelessWidget {
  final String label;
  final int current;
  final int target;
  final String display;
  final Color color;

  const _MacroRing(
    this.label,
    this.current,
    this.target,
    this.display,
    this.color,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircularPercentIndicator(
          radius: 32,
          lineWidth: 5,
          percent: 0.0,
          center: Text(
            display,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          progressColor: color,
          backgroundColor: AppColors.bgInput,
        ),
        const SizedBox(height: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
