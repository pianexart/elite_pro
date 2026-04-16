import 'package:elite_pro/screens/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.psychology,
                size: 48,
                color: AppColors.pillarMind,
              ),
              const SizedBox(height: 16),
              Text(
                'Write 3 Identity Statements',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Identity-based habits stick. Start each with "I am..." — these become your daily affirmations.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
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
                            hintText: 'I am...',
                            prefixIcon: Container(
                              margin: const EdgeInsets.all(12),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _completeOnboarding,
                  child: const Text('Start My Transformation'),
                ),
              ),
            ],
          ),
        ),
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
