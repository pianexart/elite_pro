import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../theme/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../providers/daily_log_provider.dart';
import '../../providers/workout_provider.dart';
import '../../providers/phase_provider.dart';
import '../../widgets/elite_card.dart';
import '../../widgets/section_header.dart';
import 'widgets/compliance_tile.dart';
import 'widgets/daily_schedule_card.dart';
import 'widgets/streak_counter.dart';
import 'widgets/phase_progress_bar.dart';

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
      bottomNavigationBar: BottomNavigationBar(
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
    final workout = context.watch<WorkoutProvider>();
    final today = DateFormat('EEEE, MMM d').format(DateTime.now());

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Header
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
                  StreakCounter(streak: log.currentStreak),
                ],
              ),
            ),
          ),

          // Phase Progress
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: PhaseProgressBar(
                phase: phase.currentPhase,
                progress: phase.phaseProgress,
                weekNumber: user.currentWeek,
              ),
            ),
          ),

          // Daily Score
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: EliteCard(
                gradient: AppColors.primaryGradient,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Today\'s Score',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${log.todayLog.dailyScore} / ${log.todayLog.maxScore}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          log.todayLog.scoreLabel,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: CircularProgressIndicator(
                        value: log.todayLog.completionPercent,
                        strokeWidth: 8,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation(Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Compliance Tiles
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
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
                log.todayLog.complianceItems.map((item) {
                  return ComplianceTile(
                    label: item.label,
                    emoji: item.emoji,
                    completed: item.completed,
                    onTap: () {
                      final fields = [
                        'sleptWell',
                        'hitProteinTarget',
                        'completedTraining',
                        'hit8kSteps',
                        'followedWindDown',
                        'tookGutSupplements',
                        'maintainedFast',
                        'didJournaling',
                      ];
                      final index = log.todayLog.complianceItems.indexOf(item);
                      if (index >= 0 && index < fields.length) {
                        log.toggleCompliance(fields[index]);
                      }
                    },
                  );
                }).toList(),
              ),
            ),
          ),

          // Today's Schedule
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
              child: SectionHeader(title: 'Today\'s Protocol'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: DailyScheduleCard(
                isTrainingDay:
                    DateTime.now().weekday <= 5 && DateTime.now().weekday != 3,
              ),
            ),
          ),

          // Quick Actions
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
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
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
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
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Placeholder tabs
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
                        color: m.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: m.color.withOpacity(0.3)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(m.icon, size: 36, color: m.color),
                          const SizedBox(height: 12),
                          Text(
                            m.label,
                            style: TextStyle(
                              color: m.color,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Progress', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 20),

            // Current stats
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Metrics',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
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
            ),
            const SizedBox(height: 16),

            // Phase gate criteria
            EliteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phase ${phase.currentPhaseNumber}: ${phase.currentPhase.name}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    phase.currentPhase.subtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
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
                    );
                  }),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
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
                ],
              ),
            ),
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
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.primary),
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
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                      style: const TextStyle(fontSize: 36, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    'Phase ${user.currentPhase} · Week ${user.currentWeek}',
                    style: Theme.of(context).textTheme.bodyLarge,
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
              ...user.identityStatements.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: EliteCard(
                    child: Text(
                      s,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
