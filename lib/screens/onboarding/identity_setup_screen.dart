import 'package:elite_pro/screens/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../theme/app_colors.dart';
import '../../../providers/user_provider.dart';

class IdentitySetupScreen extends StatefulWidget {
  final String name;
  final double weight;
  final double waist;
  final double sleepHours;
  final int weeklySteps;
  final int gutScore;

  const IdentitySetupScreen({
    super.key,
    required this.name,
    required this.weight,
    required this.waist,
    required this.sleepHours,
    required this.weeklySteps,
    required this.gutScore,
  });

  @override
  State<IdentitySetupScreen> createState() => _IdentitySetupScreenState();
}

class _IdentitySetupScreenState extends State<IdentitySetupScreen> {
  final List<TextEditingController> _controllers = [
    TextEditingController(
      text: 'I am an elite performer who prioritizes my health.',
    ),
    TextEditingController(
      text: 'I am someone who never misses a training session.',
    ),
    TextEditingController(
      text: 'I am a person who fuels my body with precision.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Identity Architecture')),
      body: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.pillarMind.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.pillarMind.withOpacity(0.32),
                          AppColors.pillarMind.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.pillarMind.withOpacity(0.4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.pillarMind.withOpacity(0.35),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.psychology,
                      size: 36,
                      color: AppColors.pillarMind,
                    ),
                  ).animate().scale(
                    begin: const Offset(0.85, 0.85),
                    end: const Offset(1, 1),
                    duration: 400.ms,
                    curve: Curves.easeOutBack,
                  ),
                  const SizedBox(height: 16),
                  Text(
                        'Write 3 Identity Statements',
                        style: Theme.of(context).textTheme.headlineLarge,
                      )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 120.ms)
                      .slideX(begin: 0.05, end: 0),
                  const SizedBox(height: 8),
                  Text(
                    'Identity-based habits stick. Start each with "I am…" — these become your daily affirmations.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView.separated(
                      itemCount: 3,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Statement ${index + 1}',
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _controllers[index],
                                  maxLines: 2,
                                  decoration: InputDecoration(
                                    hintText: 'I am…',
                                    prefixIcon: Container(
                                      margin: const EdgeInsets.all(12),
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors.primary.withOpacity(0.3),
                                            AppColors.primary.withOpacity(0.08),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: AppColors.primary.withOpacity(
                                            0.4,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        '${index + 1}',
                                        style: const TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                            .animate()
                            .fadeIn(
                              duration: 350.ms,
                              delay: (300 + index * 80).ms,
                            )
                            .slideY(begin: 0.08, end: 0);
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.45),
                            blurRadius: 22,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _completeOnboarding,
                        child: const Text('Start My Transformation'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _completeOnboarding() async {
    final statements = _controllers
        .map((c) => c.text.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    await context.read<UserProvider>().completeOnboarding(
      name: widget.name,
      bodyWeight: widget.weight,
      waistCircumference: widget.waist,
      avgSleep: widget.sleepHours,
      weeklySteps: widget.weeklySteps,
      gutScore: widget.gutScore,
      identityStatements: statements,
    );
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
        (route) => false,
      );
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }
}
