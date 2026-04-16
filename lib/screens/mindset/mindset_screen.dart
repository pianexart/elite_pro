import 'package:flutter/material.dart';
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Identity Statements
            const SectionHeader(title: 'Daily Identity Review'),
            const SizedBox(height: 8),
            ...user.identityStatements.asMap().entries.map((e) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: EliteCard(
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            '${e.key + 1}',
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          e.value,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppColors.textPrimary,
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),

            // Habit Engineering Rules
            const SectionHeader(title: 'Habit Engineering'),
            const SizedBox(height: 8),
            _HabitRule(
              '2-Minute Rule',
              'Scale any new habit to <2 min. "Go to the gym" becomes "Put on gym shoes."',
              Icons.timer,
            ),
            _HabitRule(
              'Habit Stacking',
              'After [CURRENT HABIT], I will [NEW HABIT]. Link to anchors.',
              Icons.link,
            ),
            _HabitRule(
              'Environment Design',
              'Remove friction for good habits. Add friction for bad ones.',
              Icons.home,
            ),
            _HabitRule(
              'Never Miss Twice',
              'One miss is an accident. Two is a pattern. Show up imperfectly.',
              Icons.repeat,
            ),
            _HabitRule(
              'Loss Aversion',
              'Focus on what you lose by NOT doing it, not what you gain.',
              Icons.trending_down,
            ),
            const SizedBox(height: 24),

            // Environment Checklist
            const SectionHeader(title: 'Environment Architecture'),
            const SizedBox(height: 8),
            EliteCard(
              child: Column(
                children: [
                  _EnvItem('Remove junk food from house'),
                  _EnvItem('Place gym bag by front door'),
                  _EnvItem('Set phone alarms for every protocol'),
                  _EnvItem('Put supplements in daily pill organizer'),
                  _EnvItem('Set device grayscale schedule at 9 PM'),
                  _EnvItem('Keep water bottle visible at desk'),
                  _EnvItem('Place journal and pen on nightstand'),
                ],
              ),
            ),
          ],
        ),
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
            Icon(icon, color: AppColors.accent, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(desc, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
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
    return CheckboxListTile(
      value: _done,
      onChanged: (v) => setState(() => _done = v ?? false),
      title: Text(widget.label, style: Theme.of(context).textTheme.bodyMedium),
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}
