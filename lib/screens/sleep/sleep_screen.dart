import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/supplement.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';

class SleepScreen extends StatelessWidget {
  const SleepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sleepSupplements = Supplement.fullStack
        .where((s) => s.timing == SupplementTiming.beforeBed)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Sleep Optimizer')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // EESP Protocol
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EESP Wind-Down Protocol',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Elite Evening Shutdown Protocol \u2014 90 minutes to optimal sleep.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  _TimelineItem(
                    '8:30 PM',
                    'Electronic Cutoff',
                    'Screens off or grayscale mode. No work email.',
                    AppColors.warning,
                  ),
                  _TimelineItem(
                    '9:00 PM',
                    'Wind-Down Activities',
                    'Reading, stretching, journaling, meditation.',
                    AppColors.pillarMind,
                  ),
                  _TimelineItem(
                    '9:00 PM',
                    'Sleep Supplement Stack',
                    'Mg Glycinate + Apigenin + L-Theanine + L-Glutamine',
                    AppColors.pillarGut,
                  ),
                  _TimelineItem(
                    '9:30 PM',
                    'Final Preparation',
                    'Room temp 65-68\u00b0F, blackout curtains, white noise.',
                    AppColors.primary,
                  ),
                  _TimelineItem(
                    '10:00 PM',
                    'Lights Out',
                    'Target 7.5-8 hours of sleep.',
                    AppColors.phase4,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Start timer button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/wind-down'),
                icon: const Icon(Icons.nightlight_round),
                label: const Text('Start Wind-Down Timer'),
              ),
            ),
            const SizedBox(height: 24),

            // Sleep stack
            const SectionHeader(title: 'Sleep Supplement Stack'),
            const SizedBox(height: 8),
            ...sleepSupplements.map((s) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: EliteCard(
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.pillarMind.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            s.grade,
                            style: TextStyle(
                              color: s.grade == 'A'
                                  ? AppColors.success
                                  : AppColors.info,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '${s.dose} \u2014 ${s.benefit}',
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

            const SizedBox(height: 24),

            // Sleep metrics targets
            const SectionHeader(title: 'Target Metrics'),
            const SizedBox(height: 8),
            EliteCard(
              child: Column(
                children: [
                  _MetricTarget('Total Sleep Time', '\u22657.5 hours'),
                  _MetricTarget('Sleep Efficiency', '>85%'),
                  _MetricTarget('Slow-Wave Sleep', '>15%'),
                  _MetricTarget('REM Sleep', '>20%'),
                  _MetricTarget('Resting Heart Rate', '<60 bpm'),
                  _MetricTarget('HRV (RMSSD)', '>50 ms'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String desc;
  final Color color;
  const _TimelineItem(this.time, this.title, this.desc, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 65,
            child: Text(
              time,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            width: 2,
            height: 36,
            color: color.withOpacity(0.4),
            margin: const EdgeInsets.only(right: 12),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(desc, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTarget extends StatelessWidget {
  final String label;
  final String target;
  const _MetricTarget(this.label, this.target);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            target,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
