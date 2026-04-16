import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/elite_card.dart';

class DailyScheduleCard extends StatelessWidget {
  final bool isTrainingDay;

  const DailyScheduleCard({super.key, required this.isTrainingDay});

  @override
  Widget build(BuildContext context) {
    final schedule = isTrainingDay ? _trainingSchedule : _restSchedule;

    return EliteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isTrainingDay
                      ? AppColors.pillarBody.withOpacity(0.2)
                      : AppColors.pillarMind.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isTrainingDay ? 'TRAINING DAY' : 'REST DAY',
                  style: TextStyle(
                    color: isTrainingDay
                        ? AppColors.pillarBody
                        : AppColors.pillarMind,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...schedule.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    child: Text(
                      item.time,
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 24,
                    margin: const EdgeInsets.only(right: 12),
                    color: item.color.withOpacity(0.5),
                  ),
                  Expanded(
                    child: Text(
                      item.label,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static final _trainingSchedule = [
    _ScheduleItem(
      '5:30 AM',
      'Power Protocol: sunlight, electrolytes',
      AppColors.accent,
    ),
    _ScheduleItem('6:00 AM', 'Fasted walk or light mobility', AppColors.phase2),
    _ScheduleItem(
      '7:00 AM',
      'Breakfast (40-50g protein)',
      AppColors.pillarBody,
    ),
    _ScheduleItem('8-12 PM', 'Deep Work Block', AppColors.primary),
    _ScheduleItem('12:30 PM', 'Lunch + walking', AppColors.phase2),
    _ScheduleItem('4:00 PM', 'Training session (45 min)', AppColors.pillarBody),
    _ScheduleItem(
      '5:15 PM',
      'Post-workout shake + creatine',
      AppColors.pillarBody,
    ),
    _ScheduleItem('6:30 PM', 'Dinner + supplements', AppColors.pillarGut),
    _ScheduleItem('8:30 PM', 'Wind-down starts', AppColors.pillarMind),
    _ScheduleItem('10:00 PM', 'Lights out', AppColors.pillarMind),
  ];

  static final _restSchedule = [
    _ScheduleItem(
      '5:30 AM',
      'Power Protocol: sunlight, electrolytes',
      AppColors.accent,
    ),
    _ScheduleItem('6:00 AM', 'Fasted walk (30 min)', AppColors.phase2),
    _ScheduleItem('7:00 AM', 'Breakfast (lower carb)', AppColors.pillarBody),
    _ScheduleItem('8-12 PM', 'Deep Work Block', AppColors.primary),
    _ScheduleItem('12:30 PM', 'Lunch + 10 min walk', AppColors.phase2),
    _ScheduleItem(
      '3:00 PM',
      'Light mobility / stretch (20 min)',
      AppColors.phase2,
    ),
    _ScheduleItem('6:30 PM', 'Dinner + supplements', AppColors.pillarGut),
    _ScheduleItem('7:30 PM', 'Journaling + identity review', AppColors.accent),
    _ScheduleItem('8:30 PM', 'Wind-down starts', AppColors.pillarMind),
    _ScheduleItem('10:00 PM', 'Lights out', AppColors.pillarMind),
  ];
}

class _ScheduleItem {
  final String time;
  final String label;
  final Color color;
  const _ScheduleItem(this.time, this.label, this.color);
}
