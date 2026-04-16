import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../models/workout.dart';
import '../../providers/workout_provider.dart';
import '../../providers/daily_log_provider.dart';
import 'exercise_card.dart';

class WorkoutPlayerScreen extends StatefulWidget {
  final MuscleGroup? type;
  const WorkoutPlayerScreen({super.key, this.type});

  @override
  State<WorkoutPlayerScreen> createState() => _WorkoutPlayerScreenState();
}

class _WorkoutPlayerScreenState extends State<WorkoutPlayerScreen> {
  Timer? _timer;
  int _seconds = 0;
  int _restSeconds = 0;
  bool _resting = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _seconds++;
        if (_resting && _restSeconds > 0) {
          _restSeconds--;
          if (_restSeconds == 0) _resting = false;
        }
      });
    });
  }

  void _startRest(int seconds) {
    setState(() {
      _resting = true;
      _restSeconds = seconds;
    });
  }

  String _formatTime(int s) {
    final m = s ~/ 60;
    final sec = s % 60;
    return '${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wp = context.watch<WorkoutProvider>();
    final session = wp.activeSession;

    if (session == null) {
      return Scaffold(
        backgroundColor: AppColors.bgDark,
        appBar: AppBar(title: const Text('Emergency 20')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Emergency 20-Minute Protocol',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '5 rounds \u00d7 3 exercises \u00d7 45s on / 15s off',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              ...WorkoutTemplates.emergency20.map((ex) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ExerciseCard(exercise: ex, isEmergency: true),
                );
              }),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: Text(session.dayLabel),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                _formatTime(_seconds),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Rest timer bar
          if (_resting)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              color: AppColors.primary.withOpacity(0.15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.timer, color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Rest: ${_formatTime(_restSeconds)}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

          // Exercise list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: session.exercises.length,
              itemBuilder: (context, index) {
                final exercise = session.exercises[index];
                final sets = wp.activeSets[exercise.id] ?? [];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExerciseCard(exercise: exercise),
                      const SizedBox(height: 8),
                      ...sets.asMap().entries.map((entry) {
                        final setIndex = entry.key;
                        final set = entry.value;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: set.completed
                                ? AppColors.success.withOpacity(0.1)
                                : AppColors.bgCard,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 32,
                                child: Text(
                                  'S${setIndex + 1}',
                                  style: TextStyle(
                                    color: set.completed
                                        ? AppColors.success
                                        : AppColors.textMuted,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 70,
                                      height: 36,
                                      child: TextField(
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          hintText: 'lbs',
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 6,
                                              ),
                                          isDense: true,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                          filled: true,
                                          fillColor: AppColors.bgInput,
                                        ),
                                        style: const TextStyle(fontSize: 14),
                                        onChanged: (v) {
                                          final w = double.tryParse(v);
                                          if (w != null) {
                                            wp.updateSet(
                                              exercise.id,
                                              setIndex,
                                              weight: w,
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      '\u00d7',
                                      style: TextStyle(
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      width: 50,
                                      height: 36,
                                      child: TextField(
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          hintText: 'reps',
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 6,
                                              ),
                                          isDense: true,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            borderSide: BorderSide.none,
                                          ),
                                          filled: true,
                                          fillColor: AppColors.bgInput,
                                        ),
                                        style: const TextStyle(fontSize: 14),
                                        onChanged: (v) {
                                          final r = int.tryParse(v);
                                          if (r != null) {
                                            wp.updateSet(
                                              exercise.id,
                                              setIndex,
                                              reps: r,
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  set.completed
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: set.completed
                                      ? AppColors.success
                                      : AppColors.textMuted,
                                ),
                                onPressed: () {
                                  wp.updateSet(
                                    exercise.id,
                                    setIndex,
                                    completed: !set.completed,
                                  );
                                  if (!set.completed) {
                                    // Start 90s rest after compound, 60s after isolation
                                    final rest =
                                        exercise.category ==
                                            ExerciseCategory.compound
                                        ? 90
                                        : 60;
                                    _startRest(rest);
                                  }
                                },
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),

          // Finish button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  await wp.completeWorkout();
                  if (context.mounted) {
                    context.read<DailyLogProvider>().toggleCompliance(
                      'completedTraining',
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          '\u{1F4AA} Workout complete! Great work.',
                        ),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                },
                child: const Text('Complete Workout'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
