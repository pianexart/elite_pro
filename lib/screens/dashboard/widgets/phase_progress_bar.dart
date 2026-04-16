import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../theme/app_colors.dart';
import '../../../models/phase.dart';

class PhaseProgressBar extends StatelessWidget {
  final ProgramPhase phase;
  final double progress;
  final int weekNumber;

  const PhaseProgressBar({
    super.key,
    required this.phase,
    required this.progress,
    required this.weekNumber,
  });

  @override
  Widget build(BuildContext context) {
    final phaseColor = [
      AppColors.phase1,
      AppColors.phase2,
      AppColors.phase3,
      AppColors.phase4,
    ][phase.number - 1];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: phaseColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: phaseColor.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Phase ${phase.number}: ${phase.name}',
                style: TextStyle(
                  color: phaseColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Week $weekNumber / 16',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearPercentIndicator(
            lineHeight: 8,
            percent: progress.clamp(0.0, 1.0),
            backgroundColor: AppColors.bgInput,
            progressColor: phaseColor,
            barRadius: const Radius.circular(4),
            padding: EdgeInsets.zero,
          ),
          const SizedBox(height: 6),
          Text(
            '${(progress * 100).round()}% gate criteria met',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
