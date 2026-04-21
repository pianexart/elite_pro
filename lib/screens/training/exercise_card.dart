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
        gradient: LinearGradient(
          colors: [AppColors.bgCardLight, AppColors.bgCard],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: categoryColor.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: categoryColor.withOpacity(0.10),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [categoryColor, categoryColor.withOpacity(0.4)],
              ),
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
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${exercise.sets} sets × ${exercise.reps}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  categoryColor.withOpacity(0.25),
                  categoryColor.withOpacity(0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: categoryColor.withOpacity(0.35)),
            ),
            child: Text(
              exercise.category.name.toUpperCase(),
              style: TextStyle(
                color: categoryColor,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
