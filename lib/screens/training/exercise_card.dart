import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/workout.dart';

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final bool isEmergency;

  const ExerciseCard({
    super.key,
    required this.exercise,
    this.isEmergency = false,
  });

  @override
  Widget build(BuildContext context) {
    final categoryColor = switch (exercise.category) {
      ExerciseCategory.compound => AppColors.pillarBody,
      ExerciseCategory.isolation => AppColors.primary,
      ExerciseCategory.cardio => AppColors.phase3,
      ExerciseCategory.core => AppColors.pillarGut,
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: categoryColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  '${exercise.sets} sets \u00d7 ${exercise.reps}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: categoryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              exercise.category.name.toUpperCase(),
              style: TextStyle(
                color: categoryColor,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
