import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../theme/app_colors.dart';
import '../../models/phase.dart';
import '../../providers/user_provider.dart';
import '../../providers/phase_provider.dart';
import '../../providers/daily_log_provider.dart';
import '../../widgets/elite_card.dart';

class WeeklyReviewScreen extends StatefulWidget {
  const WeeklyReviewScreen({super.key});

  @override
  State<WeeklyReviewScreen> createState() => _WeeklyReviewScreenState();
}

class _WeeklyReviewScreenState extends State<WeeklyReviewScreen> {
  final Map<String, int> _scores = {
    'Sleep': 5,
    'Nutrition': 5,
    'Training': 5,
    'Steps & Movement': 5,
    'Gut Health': 5,
    'Mindset': 5,
    'Time Management': 5,
    'Overall Energy': 5,
  };

  final _intentionController = TextEditingController();

  String get _lowestModule {
    String lowest = _scores.keys.first;
    int lowestScore = _scores.values.first;
    for (final entry in _scores.entries) {
      if (entry.value < lowestScore) {
        lowest = entry.key;
        lowestScore = entry.value;
      }
    }
    return lowest;
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    final avg = _scores.values.reduce((a, b) => a + b) / _scores.length;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Weekly Executive Review')),
      body: SingleChildScrollView(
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
                        'Week',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      Text(
                        '${user.currentWeek}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Average',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      Text(
                        '${avg.toStringAsFixed(1)}/10',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Score Each Module (1-10)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ..._scores.keys.map((module) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          module,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${_scores[module]}',
                          style: TextStyle(
                            color: _scores[module]! >= 7
                                ? AppColors.success
                                : _scores[module]! >= 4
                                ? AppColors.warning
                                : AppColors.error,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _scores[module]!.toDouble(),
                      min: 1,
                      max: 10,
                      divisions: 9,
                      onChanged: (v) =>
                          setState(() => _scores[module] = v.round()),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 16),

            // Lowest behavior
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lowest Scoring Area',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.flag,
                          color: AppColors.error,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$_lowestModule (${_scores[_lowestModule]}/10)',
                          style: const TextStyle(
                            color: AppColors.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Implementation intention
            Text(
              'Implementation Intention',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Write one specific action for improving $_lowestModule this week:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _intentionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText:
                    'When [SITUATION], I will [BEHAVIOR] because [REASON]...',
              ),
            ),
            const SizedBox(height: 24),

            // Save
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  final review = WeeklyReview(
                    id: const Uuid().v4(),
                    date: DateTime.now(),
                    weekNumber: user.currentWeek,
                    moduleScores: Map.from(_scores),
                    lowestBehavior: _lowestModule,
                    implementationIntention: _intentionController.text.trim(),
                    streakDays: context.read<DailyLogProvider>().currentStreak,
                  );
                  await context.read<PhaseProvider>().saveWeeklyReview(review);

                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          '\u{1F4CA} Weekly review saved! Keep pushing.',
                        ),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                },
                child: const Text('Save Review'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _intentionController.dispose();
    super.dispose();
  }
}
