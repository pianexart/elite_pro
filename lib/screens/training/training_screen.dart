import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/workout.dart';
import '../../providers/workout_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';
import 'workout_player_screen.dart';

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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.warning.withOpacity(0.28),
                    AppColors.warning.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.warning.withOpacity(0.45)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.spa, size: 14, color: AppColors.warning),
                  SizedBox(width: 4),
                  Text(
                    'DELOAD',
                    style: TextStyle(
                      color: AppColors.warning,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EliteCard(
              gradient: AppColors.primaryGradient,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'THIS WEEK',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: 0,
                          end: wp.thisWeekSessionCount.toDouble(),
                        ),
                        duration: const Duration(milliseconds: 600),
                        builder: (_, v, __) => Text(
                          '${v.round()} / 4 sessions',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0,
                            end: (wp.thisWeekSessionCount / 4).clamp(0.0, 1.0),
                          ),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutCubic,
                          builder: (_, v, __) => CircularProgressIndicator(
                            value: v,
                            strokeWidth: 6,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            valueColor: const AlwaysStoppedAnimation(
                              Colors.white,
                            ),
                          ),
                        ),
                        Text(
                          '${(wp.thisWeekSessionCount / 4 * 100).round()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.06, end: 0),
            const SizedBox(height: 24),
            const SectionHeader(title: 'EPTS 4-Day Split'),
            const SizedBox(height: 10),
            ..._buildWorkoutCards(context, wp),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Quick Options'),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => _startWorkout(context, wp, null),
              child: EliteCard(
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.warning.withOpacity(0.30),
                            AppColors.warning.withOpacity(0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.warning.withOpacity(0.40),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.warning.withOpacity(0.22),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.flash_on,
                        color: AppColors.warning,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Emergency 20 Protocol',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '20-min bodyweight circuit · travel/time-crunch',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.textMuted),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildWorkoutCards(BuildContext context, WorkoutProvider wp) {
    final workouts = [
      (
        MuscleGroup.push,
        'Day 1 — Push',
        'Chest / Shoulders / Triceps',
        Icons.arrow_upward,
        AppColors.pillarBody,
      ),
      (
        MuscleGroup.pull,
        'Day 2 — Pull',
        'Back / Biceps / Rear Delts',
        Icons.arrow_downward,
        AppColors.phase2,
      ),
      (
        MuscleGroup.lower,
        'Day 3 — Lower',
        'Legs / Glutes / Core',
        Icons.accessibility_new,
        AppColors.phase3,
      ),
      (
        MuscleGroup.metabolic,
        'Day 4 — Metabolic',
        'AMRAP Conditioning Circuit',
        Icons.local_fire_department,
        AppColors.phase4,
      ),
    ];

    return workouts.asMap().entries.map((entry) {
      final i = entry.key;
      final w = entry.value;
      final isToday = w.$1 == wp.todaysWorkout;
      return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => _startWorkout(context, wp, w.$1),
              child: EliteCard(
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            w.$5.withOpacity(0.30),
                            w.$5.withOpacity(0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: w.$5.withOpacity(0.4)),
                        boxShadow: [
                          BoxShadow(
                            color: w.$5.withOpacity(0.25),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(w.$4, color: w.$5, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                w.$2,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              if (isToday) ...[
                                const SizedBox(width: 8),
                                Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors.success.withOpacity(0.28),
                                            AppColors.success.withOpacity(0.08),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: AppColors.success.withOpacity(
                                            0.4,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        'TODAY',
                                        style: TextStyle(
                                          color: AppColors.success,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    )
                                    .animate(
                                      onPlay: (c) => c.repeat(reverse: true),
                                    )
                                    .fadeIn(duration: 800.ms),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            w.$3,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .animate()
          .fadeIn(duration: 350.ms, delay: (i * 70).ms)
          .slideX(begin: 0.05, end: 0);
    }).toList();
  }

  void _startWorkout(
    BuildContext context,
    WorkoutProvider wp,
    MuscleGroup? type,
  ) {
    if (type != null) wp.startWorkout(type);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WorkoutPlayerScreen(type: type)),
    );
  }
}
