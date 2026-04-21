import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/daily_log_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/elite_card.dart';

class HydrationTracker extends StatelessWidget {
  const HydrationTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final log = context.watch<DailyLogProvider>();
    final target = context.watch<UserProvider>().profile.dailyWaterOz;
    final consumed = log.todayLog.waterOzConsumed;
    final pct = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;

    return EliteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.info.withOpacity(0.3),
                          AppColors.info.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: AppColors.info.withOpacity(0.4),
                      ),
                    ),
                    child: const Icon(
                      Icons.local_drink,
                      color: AppColors.info,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text('Water', style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: consumed.toDouble()),
                duration: const Duration(milliseconds: 500),
                builder: (_, v, __) => Text(
                  '${v.round()} / ${target.round()} oz',
                  style: const TextStyle(
                    color: AppColors.info,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: pct),
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeOutCubic,
                  builder: (_, v, __) => LinearProgressIndicator(
                    value: v,
                    minHeight: 10,
                    backgroundColor: AppColors.bgInput,
                    valueColor: const AlwaysStoppedAnimation(AppColors.info),
                  ),
                ),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(
                duration: 1800.ms,
                color: AppColors.info.withOpacity(0.18),
              ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _WaterButton(
                  icon: Icons.remove,
                  label: '-8 oz',
                  color: AppColors.textMuted,
                  onTap: () => log.updateWater((consumed - 8).clamp(0, 999)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _WaterButton(
                  icon: Icons.add,
                  label: '+8 oz',
                  color: AppColors.info,
                  onTap: () => log.updateWater(consumed + 8),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _WaterButton(
                  icon: Icons.add,
                  label: '+16 oz',
                  color: AppColors.info,
                  onTap: () => log.updateWater(consumed + 16),
                  filled: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WaterButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool filled;
  const _WaterButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: filled
              ? LinearGradient(colors: [color, color.withOpacity(0.75)])
              : LinearGradient(
                  colors: [color.withOpacity(0.18), color.withOpacity(0.04)],
                ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(filled ? 0.0 : 0.35)),
          boxShadow: filled
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: filled ? Colors.white : color, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: filled ? Colors.white : color,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
