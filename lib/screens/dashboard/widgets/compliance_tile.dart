import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class ComplianceTile extends StatelessWidget {
  final String label;
  final String emoji;
  final bool completed;
  final VoidCallback onTap;

  const ComplianceTile({
    super.key,
    required this.label,
    required this.emoji,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: completed
              ? AppColors.success.withOpacity(0.15)
              : AppColors.bgCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: completed
                ? AppColors.success.withOpacity(0.5)
                : AppColors.bgCardLight,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: completed
                      ? AppColors.success
                      : AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: completed ? FontWeight.w600 : FontWeight.w400,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (completed)
              const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
