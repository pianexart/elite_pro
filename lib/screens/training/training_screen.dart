import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/workout.dart';
import '../../providers/workout_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';
import 'workout_player_screen.dart';
import 'exercise_card.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wp = context.watch<WorkoutProvider>();

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Training System'),
        actions: [
          if (wp.isDeloadWeek)
            Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.spa, size: 16, color: AppColors.warning),
                  SizedBox(width: 4),
                  Text(
                    'DELOAD',
                    style: TextStyle(
                      color: AppColors.warning,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Weekly progress
            EliteCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This Week',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${wp.thisWeekSessionCount} / 4 sessions',
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CircularProgressIndicator(
                      value: wp.thisWeekSessionCount / 4,
                      strokeWidth: 6,
                      backgroundColor: AppColors.bgInput,
                      valueColor: const AlwaysStoppedAnimation(
                        AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // EPTS 4-Day Split
            const SectionHeader(title: 'EPTS 4-Day Split'),
            const SizedBox(height: 8),
            ..._buildWorkoutCards(context, wp),

            const SizedBox(height: 24),

            // Emergency 20
            const SectionHeader(title: 'Quick Options'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _startWorkout(context, wp, null),
              child: EliteCard(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.flash_on,
                        color: AppColors.warning,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Emergency 20 Protocol',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '20-min bodyweight circuit for travel/time-crunch',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.textMuted),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildWorkoutCards(BuildContext context, WorkoutProvider wp) {
    final workouts = [
      (
        MuscleGroup.push,
        'Day 1 \u2014 Push',
        'Chest / Shoulders / Triceps',
        Icons.arrow_upward,
        AppColors.pillarBody,
      ),
      (
        MuscleGroup.pull,
        'Day 2 \u2014 Pull',
        'Back / Biceps / Rear Delts',
        Icons.arrow_downward,
        AppColors.phase2,
      ),
      (
        MuscleGroup.lower,
        'Day 3 \u2014 Lower',
        'Legs / Glutes / Core',
        Icons.accessibility_new,
        AppColors.phase3,
      ),
      (
        MuscleGroup.metabolic,
        'Day 4 \u2014 Metabolic',
        'AMRAP Conditioning Circuit',
        Icons.local_fire_department,
        AppColors.phase4,
      ),
    ];

    return workouts.map((w) {
      final isToday = w.$1 == wp.todaysWorkout;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GestureDetector(
          onTap: () => _startWorkout(context, wp, w.$1),
          child: EliteCard(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: w.$5.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(w.$4, color: w.$5),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            w.$2,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          if (isToday) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'TODAY',
                                style: TextStyle(
                                  color: AppColors.success,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(w.$3, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                const Icon(Icons.play_arrow, color: AppColors.primary),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  void _startWorkout(
    BuildContext context,
    WorkoutProvider wp,
    MuscleGroup? type,
  ) {
    if (type != null) {
      wp.startWorkout(type);
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WorkoutPlayerScreen(type: type)),
    );
  }
}
