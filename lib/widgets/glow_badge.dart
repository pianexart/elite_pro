import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GlowBadge extends StatelessWidget {
  const GlowBadge({
    super.key,
    required this.label,
    this.icon,
    this.gradient = AppColors.aurora,
  });

  final String label;
  final IconData? icon;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [BoxShadow(
          color: AppColors.accent.withOpacity(0.35),
          blurRadius: 16, spreadRadius: -2)]),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 6),
        ],
        Text(label,
          style: const TextStyle(
            color: Colors.white, fontSize: 11,
            fontWeight: FontWeight.w700, letterSpacing: 0.8)),
      ]),
    );
  }
}