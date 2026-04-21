import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';

class MindsetScreen extends StatelessWidget {
  const MindsetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Mindset & Habits')),
      body: Stack(
        children: [
          Positioned(
            top: -60,
            left: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.16),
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
                const SectionHeader(title: 'Daily Identity Review'),
                const SizedBox(height: 10),
                ...user.identityStatements.asMap().entries.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child:
                        EliteCard(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.accent.withOpacity(0.30),
                                          AppColors.accent.withOpacity(0.06),
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.accent.withOpacity(
                                          0.4,
                                        ),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.accent.withOpacity(
                                            0.25,
                                          ),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      '${e.key + 1}',
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      '“${e.value}”',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: AppColors.textPrimary,
                                            fontStyle: FontStyle.italic,
                                            height: 1.4,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 380.ms, delay: (e.key * 70).ms)
                            .slideX(begin: 0.05, end: 0),
                  );
                }),
                const SizedBox(height: 28),
                const SectionHeader(title: 'Habit Engineering'),
                const SizedBox(height: 10),
                const _HabitRule(
                  '2-Minute Rule',
                  'Scale any new habit to <2 min. "Go to the gym" becomes "Put on gym shoes."',
                  Icons.timer,
                ),
                const _HabitRule(
                  'Habit Stacking',
                  'After [CURRENT HABIT], I will [NEW HABIT]. Link to anchors.',
                  Icons.link,
                ),
                const _HabitRule(
                  'Environment Design',
                  'Remove friction for good habits. Add friction for bad ones.',
                  Icons.home,
                ),
                const _HabitRule(
                  'Never Miss Twice',
                  'One miss is an accident. Two is a pattern. Show up imperfectly.',
                  Icons.repeat,
                ),
                const _HabitRule(
                  'Loss Aversion',
                  'Focus on what you lose by NOT doing it, not what you gain.',
                  Icons.trending_down,
                ),
                const SizedBox(height: 28),
                const SectionHeader(title: 'Environment Architecture'),
                const SizedBox(height: 10),
                EliteCard(
                  child: Column(
                    children: const [
                      _EnvItem('Remove junk food from house'),
                      _EnvItem('Place gym bag by front door'),
                      _EnvItem('Set phone alarms for every protocol'),
                      _EnvItem('Put supplements in daily pill organizer'),
                      _EnvItem('Set device grayscale schedule at 9 PM'),
                      _EnvItem('Keep water bottle visible at desk'),
                      _EnvItem('Place journal and pen on nightstand'),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 250.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HabitRule extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;
  const _HabitRule(this.title, this.desc, this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: EliteCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.28),
                    AppColors.accent.withOpacity(0.06),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.accent.withOpacity(0.4)),
              ),
              child: Icon(icon, color: AppColors.accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(desc, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.05, end: 0),
    );
  }
}

class _EnvItem extends StatefulWidget {
  final String label;
  const _EnvItem(this.label);
  @override
  State<_EnvItem> createState() => _EnvItemState();
}

class _EnvItemState extends State<_EnvItem> {
  bool _done = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        gradient: _done
            ? LinearGradient(
                colors: [
                  AppColors.accent.withOpacity(0.14),
                  AppColors.accent.withOpacity(0.02),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _done
              ? AppColors.accent.withOpacity(0.35)
              : Colors.transparent,
        ),
      ),
      child: CheckboxListTile(
        value: _done,
        onChanged: (v) => setState(() => _done = v ?? false),
        activeColor: AppColors.accent,
        title: Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            decoration: _done ? TextDecoration.lineThrough : null,
            color: _done ? AppColors.textMuted : AppColors.textPrimary,
          ),
        ),
        dense: true,
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }
}
