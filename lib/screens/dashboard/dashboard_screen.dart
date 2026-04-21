import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../theme/app_colors.dart';
import '../../models/phase.dart';
import '../../providers/user_provider.dart';
import '../../providers/daily_log_provider.dart';
import '../../providers/workout_provider.dart';
import '../../providers/phase_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: IndexedStack(
        index: _navIndex,
        children: const [
          _HomeTab(),
          _ModulesTab(),
          _ProgressTab(),
          _ProfileTab(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.cardBorder, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _navIndex,
          onTap: (i) => setState(() => _navIndex = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Today',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Modules',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.insights_rounded),
              label: 'Progress',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    final log = context.watch<DailyLogProvider>();
    final phase = context.watch<PhaseProvider>();
    // ignore: unused_local_variable
    final workout = context.watch<WorkoutProvider>();
    final today = DateFormat('EEEE, MMM d').format(DateTime.now());

    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good ${_greeting()}, ${user.name}',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        today,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  _StreakCounter(streak: log.currentStreak),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: _PhaseProgressBar(
                phase: phase.currentPhase,
                progress: phase.phaseProgress,
                weekNumber: user.currentWeek,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.35),
                      blurRadius: 26,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: EliteCard(
                  gradient: AppColors.primaryGradient,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TODAY\u2019S SCORE',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          TweenAnimationBuilder<double>(
                            tween: Tween(
                              begin: 0,
                              end: log.todayLog.dailyScore.toDouble(),
                            ),
                            duration: const Duration(milliseconds: 600),
                            builder: (_, v, __) => Text(
                              '${v.round()} / ${log.todayLog.maxScore}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 38,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          Text(
                            log.todayLog.scoreLabel,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.85),
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween(
                                begin: 0,
                                end: log.todayLog.completionPercent,
                              ),
                              duration: const Duration(milliseconds: 700),
                              curve: Curves.easeOutCubic,
                              builder: (_, v, __) => CircularProgressIndicator(
                                value: v,
                                strokeWidth: 8,
                                backgroundColor: Colors.white24,
                                valueColor: const AlwaysStoppedAnimation(
                                  Colors.white,
                                ),
                              ),
                            ),
                            Text(
                              '${(log.todayLog.completionPercent * 100).round()}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
              child: SectionHeader(title: 'Daily Behaviors'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.2,
              ),
              delegate: SliverChildListDelegate(
                log.todayLog.complianceItems.asMap().entries.map((entry) {
                  final i = entry.key;
                  final item = entry.value;
                  return _ComplianceTile(
                        label: item.label,
                        emoji: item.emoji,
                        completed: item.completed,
                        onTap: () {
                          const fields = [
                            'sleptWell',
                            'hitProteinTarget',
                            'completedTraining',
                            'hit8kSteps',
                            'followedWindDown',
                            'tookGutSupplements',
                            'maintainedFast',
                            'didJournaling',
                          ];
                          if (i < fields.length)
                            log.toggleCompliance(fields[i]);
                        },
                      )
                      .animate()
                      .fadeIn(duration: 320.ms, delay: (i * 40).ms)
                      .scale(
                        begin: const Offset(0.92, 0.92),
                        end: const Offset(1, 1),
                      );
                }).toList(),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
              child: SectionHeader(title: 'Today\u2019s Protocol'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _DailyScheduleCard(
                isTrainingDay:
                    DateTime.now().weekday <= 5 && DateTime.now().weekday != 3,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
              child: SectionHeader(title: 'Quick Actions'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              child: Row(
                children: [
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.fitness_center,
                      label: 'Start\nWorkout',
                      color: AppColors.pillarBody,
                      onTap: () => Navigator.pushNamed(context, '/training'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.restaurant,
                      label: 'Log\nMeal',
                      color: AppColors.phase2,
                      onTap: () => Navigator.pushNamed(context, '/nutrition'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.nightlight_round,
                      label: 'Wind\nDown',
                      color: AppColors.pillarMind,
                      onTap: () => Navigator.pushNamed(context, '/wind-down'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'morning';
    if (hour < 17) return 'afternoon';
    return 'evening';
  }
}

class _StreakCounter extends StatelessWidget {
  final int streak;
  const _StreakCounter({required this.streak});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.warning.withOpacity(0.28),
            AppColors.error.withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.warning.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: AppColors.warning.withOpacity(0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 18))
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(
                begin: const Offset(0.9, 0.9),
                end: const Offset(1.1, 1.1),
                duration: 900.ms,
                curve: Curves.easeInOut,
              ),
          const SizedBox(width: 6),
          Text(
            '$streak',
            style: const TextStyle(
              color: AppColors.warning,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'day',
            style: TextStyle(
              color: AppColors.warning,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PhaseProgressBar extends StatelessWidget {
  final ProgramPhase phase;
  final double progress;
  final int weekNumber;
  const _PhaseProgressBar({
    required this.phase,
    required this.progress,
    required this.weekNumber,
  });

  @override
  Widget build(BuildContext context) {
    final phaseColors = [
      AppColors.phase1,
      AppColors.phase2,
      AppColors.phase3,
      AppColors.phase4,
    ];
    final color = phaseColors[(phase.number - 1).clamp(0, 3)];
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.30),
                          color.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: color.withOpacity(0.4)),
                    ),
                    child: Text(
                      'PHASE ${phase.number}',
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    phase.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Text(
                'Week $weekNumber / 16',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(phase.subtitle, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 8,
                backgroundColor: AppColors.bgInput,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ComplianceTile extends StatelessWidget {
  final String label;
  final String emoji;
  final bool completed;
  final VoidCallback onTap;
  const _ComplianceTile({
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
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          gradient: completed
              ? LinearGradient(
                  colors: [
                    AppColors.success.withOpacity(0.28),
                    AppColors.success.withOpacity(0.06),
                  ],
                )
              : LinearGradient(
                  colors: [AppColors.bgCard, AppColors.bgCardLight],
                ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: completed
                ? AppColors.success.withOpacity(0.4)
                : AppColors.cardBorder,
          ),
          boxShadow: completed
              ? [
                  BoxShadow(
                    color: AppColors.success.withOpacity(0.22),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            AnimatedScale(
              scale: completed ? 1.1 : 1.0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              child: Text(emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: completed ? AppColors.success : AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  decoration: completed ? TextDecoration.none : null,
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                completed ? Icons.check_circle_rounded : Icons.circle_outlined,
                key: ValueKey(completed),
                color: completed ? AppColors.success : AppColors.textMuted,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyScheduleCard extends StatelessWidget {
  final bool isTrainingDay;
  const _DailyScheduleCard({required this.isTrainingDay});

  @override
  Widget build(BuildContext context) {
    final items = isTrainingDay
        ? const [
            (
              '6:30 AM',
              'Hydrate + supplements',
              Icons.local_drink,
              AppColors.info,
            ),
            (
              '7:00 AM',
              'Morning walk (20 min)',
              Icons.directions_walk,
              AppColors.pillarGut,
            ),
            ('12:00 PM', 'Deep-work block 1', Icons.work, AppColors.primary),
            (
              '5:30 PM',
              'Training session',
              Icons.fitness_center,
              AppColors.pillarBody,
            ),
            (
              '8:30 PM',
              'Electronic cutoff',
              Icons.phonelink_erase,
              AppColors.warning,
            ),
            ('10:00 PM', 'Lights out', Icons.bedtime, AppColors.pillarMind),
          ]
        : const [
            (
              '6:30 AM',
              'Hydrate + supplements',
              Icons.local_drink,
              AppColors.info,
            ),
            (
              '7:00 AM',
              'Morning walk (30 min)',
              Icons.directions_walk,
              AppColors.pillarGut,
            ),
            ('12:00 PM', 'Deep-work block', Icons.work, AppColors.primary),
            (
              '6:00 PM',
              'Mobility / stretching',
              Icons.self_improvement,
              AppColors.phase2,
            ),
            (
              '8:30 PM',
              'Electronic cutoff',
              Icons.phonelink_erase,
              AppColors.warning,
            ),
            ('10:00 PM', 'Lights out', Icons.bedtime, AppColors.pillarMind),
          ];

    return EliteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          return Padding(
            padding: EdgeInsets.only(bottom: i < items.length - 1 ? 10 : 0),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  child: Text(
                    item.$1,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        item.$4.withOpacity(0.25),
                        item.$4.withOpacity(0.06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: item.$4.withOpacity(0.35)),
                  ),
                  child: Icon(item.$3, size: 15, color: item.$4),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.$2,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.22), color.withOpacity(0.06)],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.20),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModulesTab extends StatelessWidget {
  const _ModulesTab();
  @override
  Widget build(BuildContext context) {
    final modules = [
      _ModuleItem(
        'Training',
        Icons.fitness_center,
        AppColors.pillarBody,
        '/training',
      ),
      _ModuleItem(
        'Nutrition',
        Icons.restaurant,
        AppColors.phase2,
        '/nutrition',
      ),
      _ModuleItem('Sleep', Icons.bedtime, AppColors.pillarMind, '/sleep'),
      _ModuleItem(
        'Gut Health',
        Icons.healing,
        AppColors.pillarGut,
        '/gut-health',
      ),
      _ModuleItem('Mindset', Icons.psychology, AppColors.accent, '/mindset'),
      _ModuleItem(
        'Weekly Review',
        Icons.assessment,
        AppColors.info,
        '/weekly-review',
      ),
      _ModuleItem('Meal Plan', Icons.menu_book, AppColors.phase3, '/meal-plan'),
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Modules', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
                itemCount: modules.length,
                itemBuilder: (context, i) {
                  final m = modules[i];
                  return GestureDetector(
                        onTap: () => Navigator.pushNamed(context, m.route),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                m.color.withOpacity(0.18),
                                m.color.withOpacity(0.04),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: m.color.withOpacity(0.35),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: m.color.withOpacity(0.18),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      m.color.withOpacity(0.28),
                                      m.color.withOpacity(0.08),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(m.icon, size: 30, color: m.color),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                m.label,
                                style: TextStyle(
                                  color: m.color,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 320.ms, delay: (i * 50).ms)
                      .slideY(begin: 0.08, end: 0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleItem {
  final String label;
  final IconData icon;
  final Color color;
  final String route;
  const _ModuleItem(this.label, this.icon, this.color, this.route);
}

class _ProgressTab extends StatelessWidget {
  const _ProgressTab();
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    final phase = context.watch<PhaseProvider>();
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Progress', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 20),
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Metrics',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  _StatRow('Body Weight', '${user.bodyWeightLbs.round()} lbs'),
                  _StatRow(
                    'Waist',
                    '${user.waistCircumferenceInches.toStringAsFixed(1)}"',
                  ),
                  _StatRow(
                    'Daily Protein Target',
                    '${user.dailyProteinGrams.round()}g',
                  ),
                  _StatRow(
                    'Training Day Calories',
                    '${user.trainingDayCalories} kcal',
                  ),
                  _StatRow('Rest Day Calories', '${user.restDayCalories} kcal'),
                  _StatRow(
                    'Daily Water Target',
                    '${user.dailyWaterOz.round()} oz',
                  ),
                  _StatRow('Program Week', '${user.currentWeek} / 16'),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
            const SizedBox(height: 16),
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phase ${phase.currentPhaseNumber}: ${phase.currentPhase.name}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    phase.currentPhase.subtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 14),
                  ...phase.currentPhase.gateCriteria.asMap().entries.map((
                    entry,
                  ) {
                    return CheckboxListTile(
                      value: entry.value.isMet,
                      onChanged: (v) =>
                          phase.toggleGateCriterion(entry.key, v ?? false),
                      title: Text(
                        entry.value.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      dense: true,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: AppColors.primary,
                    );
                  }),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.35),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () async {
                          final advanced = await phase.tryAdvancePhase();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  advanced
                                      ? 'Congratulations! Advanced to Phase ${phase.currentPhaseNumber}!'
                                      : 'Need 80%+ criteria met to advance.',
                                ),
                              ),
                            );
                          }
                        },
                        child: const Text('Check Phase Gate'),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 150.ms),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow(this.label, this.value);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().profile;
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.5),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        fontSize: 42,
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ).animate().scale(
                    begin: const Offset(0.85, 0.85),
                    end: const Offset(1, 1),
                    duration: 400.ms,
                    curve: Curves.easeOutBack,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withOpacity(0.25),
                          AppColors.primary.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.35),
                      ),
                    ),
                    child: Text(
                      'Phase ${user.currentPhase} · Week ${user.currentWeek}',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            if (user.identityStatements.isNotEmpty) ...[
              Text(
                'Identity Statements',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...user.identityStatements.asMap().entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child:
                      EliteCard(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.accent.withOpacity(0.28),
                                        AppColors.accent.withOpacity(0.06),
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.accent.withOpacity(0.4),
                                    ),
                                  ),
                                  child: Text(
                                    '${e.key + 1}',
                                    style: const TextStyle(
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    '“${e.value}”',
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(fontStyle: FontStyle.italic),
                                  ),
                                ),
                              ],
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 320.ms, delay: (e.key * 80).ms)
                          .slideX(begin: 0.05, end: 0),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
