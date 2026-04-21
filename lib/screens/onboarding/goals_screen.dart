import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aurora_button.dart';
import 'stats_screen.dart';
import '_onboarding_shell.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});
  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final _goals = const [
    (
      'Lose fat',
      Icons.local_fire_department_rounded,
      AppColors.tintTraining,
      'lose_fat',
    ),
    (
      'Build muscle',
      Icons.fitness_center_rounded,
      AppColors.accent,
      'build_muscle',
    ),
    ('Gut reset', Icons.spa_rounded, AppColors.tintGut, 'gut_reset'),
    ('Sleep & recovery', Icons.nightlight_round, AppColors.tintSleep, 'sleep'),
    (
      'Cognitive edge',
      Icons.psychology_rounded,
      AppColors.tintMindset,
      'cognitive',
    ),
    ('All of the above', Icons.auto_awesome_rounded, AppColors.gold, 'all'),
  ];

  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    return OnboardingShell(
      step: 1,
      total: 4,
      title: 'What do you want\nto transform?',
      subtitle: 'Choose one or more. We’ll tailor your 16-week plan.',
      cta: AuroraButton(
        label: 'Continue',
        icon: Icons.arrow_forward_rounded,
        onPressed: _selected.isEmpty
            ? null
            : () {
                // context.read<UserProvider>().setGoals(_selected.toList());
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StatsScreen()),
                );
              },
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
        children: [
          for (final (i, g) in _goals.indexed)
            _GoalTile(
                  label: g.$1,
                  icon: g.$2,
                  color: g.$3,
                  selected: _selected.contains(g.$4),
                  onTap: () => setState(() {
                    _selected.contains(g.$4)
                        ? _selected.remove(g.$4)
                        : _selected.add(g.$4);
                  }),
                )
                .animate()
                .fadeIn(delay: (100 * i).ms, duration: 400.ms)
                .slideY(begin: 0.1),
        ],
      ),
    );
  }
}

class _GoalTile extends StatelessWidget {
  const _GoalTile({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        gradient: selected
            ? LinearGradient(
                colors: [color.withOpacity(0.3), color.withOpacity(0.08)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: selected ? null : AppColors.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: selected ? color : AppColors.borderSoft,
          width: selected ? 1.5 : 1,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: color.withOpacity(0.35),
                  blurRadius: 24,
                  spreadRadius: -4,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const Spacer(),
                Text(label, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
