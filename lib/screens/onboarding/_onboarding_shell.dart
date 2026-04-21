import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aurora_background.dart';
import '../../widgets/gradient_text.dart';

class OnboardingShell extends StatelessWidget {
  const OnboardingShell({
    super.key,
    required this.step, required this.total,
    required this.title, required this.subtitle,
    required this.child, required this.cta,
  });

  final int step;
  final int total;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget cta;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: AuroraBackground(
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  color: AppColors.textSecondary),
                const Spacer(),
                _StepDots(step: step, total: total),
                const Spacer(),
                const SizedBox(width: 48),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                children: [
                  GradientText(title,
                    style: t.displayMedium?.copyWith(fontWeight: FontWeight.w700))
                    .animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),
                  const SizedBox(height: 12),
                  Text(subtitle,
                    style: t.bodyLarge?.copyWith(color: AppColors.textSecondary))
                    .animate().fadeIn(delay: 150.ms),
                  const SizedBox(height: 32),
                  child,
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: cta),
          ]),
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.step, required this.total});
  final int step;
  final int total;
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      for (int i = 1; i <= total; i++)
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: i == step ? 22 : 7,
          height: 7,
          decoration: BoxDecoration(
            gradient: i == step ? AppColors.aurora : null,
            color: i == step ? null : AppColors.bgRaised,
            borderRadius: BorderRadius.circular(999)),
        ),
    ]);
  }
}