import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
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
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.pillarMind.withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EliteCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.pillarMind.withOpacity(0.28),
                                  AppColors.pillarMind.withOpacity(0.08),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppColors.pillarMind.withOpacity(0.35),
                              ),
                            ),
                            child: const Icon(
                              Icons.bedtime,
                              color: AppColors.pillarMind,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'EESP Wind-Down Protocol',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Elite Evening Shutdown — 90 min to optimal sleep.',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _TimelineItem(
                        '8:30 PM',
                        'Electronic Cutoff',
                        'Screens off or grayscale mode. No work email.',
                        AppColors.warning,
                        isFirst: true,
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
                        'Room temp 65–68°F, blackout curtains, white noise.',
                        AppColors.primary,
                      ),
                      _TimelineItem(
                        '10:00 PM',
                        'Lights Out',
                        'Target 7.5–8 hours of sleep.',
                        AppColors.phase4,
                        isLast: true,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.06, end: 0),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.pillarMind.withOpacity(0.45),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/wind-down'),
                      icon: const Icon(Icons.nightlight_round),
                      label: const Text('Start Wind-Down Timer'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.pillarMind,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const SectionHeader(title: 'Sleep Supplement Stack'),
                const SizedBox(height: 10),
                ...sleepSupplements.asMap().entries.map((entry) {
                  final i = entry.key;
                  final s = entry.value;
                  final gradeColor = s.grade == 'A'
                      ? AppColors.success
                      : s.grade == 'B'
                      ? AppColors.info
                      : AppColors.warning;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child:
                        EliteCard(
                              child: Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          gradeColor.withOpacity(0.28),
                                          gradeColor.withOpacity(0.08),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: gradeColor.withOpacity(0.4),
                                      ),
                                    ),
                                    child: Text(
                                      s.grade,
                                      style: TextStyle(
                                        color: gradeColor,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${s.dose} · ${s.benefit}',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 350.ms, delay: (i * 60).ms)
                            .slideX(begin: 0.05, end: 0),
                  );
                }),
                const SizedBox(height: 28),
                const SectionHeader(title: 'Target Metrics'),
                const SizedBox(height: 10),
                EliteCard(
                  child: Column(
                    children: const [
                      _MetricTarget(
                        'Total Sleep Time',
                        '≥ 7.5 hours',
                        Icons.bed,
                      ),
                      _MetricTarget(
                        'Sleep Efficiency',
                        '> 85%',
                        Icons.trending_up,
                      ),
                      _MetricTarget('Slow-Wave Sleep', '> 15%', Icons.waves),
                      _MetricTarget('REM Sleep', '> 20%', Icons.remove_red_eye),
                      _MetricTarget(
                        'Resting Heart Rate',
                        '< 60 bpm',
                        Icons.favorite,
                      ),
                      _MetricTarget(
                        'HRV (RMSSD)',
                        '> 50 ms',
                        Icons.monitor_heart,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String desc;
  final Color color;
  final bool isFirst;
  final bool isLast;
  const _TimelineItem(
    this.time,
    this.title,
    this.desc,
    this.color, {
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 62,
            child: Text(
              time,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
          ),
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: color.withOpacity(0.6), blurRadius: 8),
                  ],
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 34,
                  margin: const EdgeInsets.symmetric(vertical: 2),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [color.withOpacity(0.6), color.withOpacity(0.15)],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(desc, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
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
  final IconData icon;
  const _MetricTarget(this.label, this.target, this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textMuted),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Text(
            target,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
