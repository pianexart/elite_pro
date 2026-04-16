import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/meal.dart';
import '../../widgets/elite_card.dart';

class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('7-Day Meal Plan')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: MealPlanTemplates.weeklyPlan.length,
        itemBuilder: (context, index) {
          final day = MealPlanTemplates.weeklyPlan[index];
          final isTraining = day['type']!.contains('Training');

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        day['day']!,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (isTraining
                                      ? AppColors.pillarBody
                                      : AppColors.pillarMind)
                                  .withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          day['type']!,
                          style: TextStyle(
                            color: isTraining
                                ? AppColors.pillarBody
                                : AppColors.pillarMind,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _MealRow('\u2600\ufe0f Breakfast', day['breakfast']!),
                  _MealRow('\u2601\ufe0f Lunch', day['lunch']!),
                  _MealRow('\ud83c\udf19 Dinner', day['dinner']!),
                  const Divider(height: 20),
                  Text(
                    day['macros']!,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MealRow extends StatelessWidget {
  final String label;
  final String description;
  const _MealRow(this.label, this.description);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(description, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
