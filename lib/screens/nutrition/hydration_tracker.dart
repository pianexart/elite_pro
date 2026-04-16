import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class HydrationTracker extends StatelessWidget {
  final int consumed;
  final int target;
  final ValueChanged<int> onAdd;

  const HydrationTracker({
    super.key,
    required this.consumed,
    required this.target,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (consumed / target).clamp(0.0, 1.0);

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: AppColors.bgInput,
                valueColor: const AlwaysStoppedAnimation(AppColors.info),
              ),
            ),
            Column(
              children: [
                const Text('\ud83d\udca7', style: TextStyle(fontSize: 24)),
                Text(
                  '$consumed oz',
                  style: const TextStyle(
                    color: AppColors.info,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'of $target oz',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [8, 12, 16].map((oz) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: ElevatedButton(
                onPressed: () => onAdd(oz),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.info.withOpacity(0.15),
                  foregroundColor: AppColors.info,
                ),
                child: Text('+$oz oz'),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
