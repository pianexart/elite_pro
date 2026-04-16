import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../theme/app_colors.dart';
import '../../../providers/user_provider.dart';
import 'identity_setup_screen.dart';

class BaselineAuditScreen extends StatefulWidget {
  const BaselineAuditScreen({super.key});

  @override
  State<BaselineAuditScreen> createState() => _BaselineAuditScreenState();
}

class _BaselineAuditScreenState extends State<BaselineAuditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  double _weight = 185;
  double _waist = 36;
  double _sleepHours = 6;
  int _weeklySteps = 30000;
  int _gutScore = 200;
  int _step = 0;

  final List<_AuditStep> _steps = [
    _AuditStep(
      'What\'s your name?',
      'We\'ll personalize your experience.',
      Icons.person,
    ),
    _AuditStep(
      'Body Weight',
      'Current body weight in pounds.',
      Icons.monitor_weight,
    ),
    _AuditStep(
      'Waist Circumference',
      'Measure at navel level in inches.',
      Icons.straighten,
    ),
    _AuditStep(
      'Average Sleep',
      'Typical hours of sleep per night.',
      Icons.bedtime,
    ),
    _AuditStep(
      'Weekly Steps',
      'Estimated total steps per week.',
      Icons.directions_walk,
    ),
    _AuditStep(
      'Gut Symptom Score',
      'Rate 0 (none) to 500 (severe). Use IBS-SSS if known.',
      Icons.healing,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Baseline Audit'),
        leading: _step > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() => _step--),
              )
            : null,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress
                LinearProgressIndicator(
                  value: (_step + 1) / _steps.length,
                  backgroundColor: AppColors.bgInput,
                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                ),
                const SizedBox(height: 8),
                Text(
                  'Step ${_step + 1} of ${_steps.length}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 32),

                // Header
                Icon(_steps[_step].icon, size: 48, color: AppColors.primary),
                const SizedBox(height: 16),
                Text(
                  _steps[_step].title,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  _steps[_step].subtitle,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),

                // Input
                Expanded(child: _buildStepInput()),

                // Next
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _nextStep,
                    child: Text(
                      _step == _steps.length - 1 ? 'Continue' : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepInput() {
    switch (_step) {
      case 0:
        return TextFormField(
          controller: _nameController,
          decoration: const InputDecoration(
            hintText: 'Enter your name',
            prefixIcon: Icon(Icons.person_outline),
          ),
          textCapitalization: TextCapitalization.words,
          validator: (v) => v == null || v.isEmpty ? 'Name is required' : null,
        );
      case 1:
        return _buildSlider(
          value: _weight,
          min: 100,
          max: 350,
          divisions: 250,
          label: '${_weight.round()} lbs',
          onChanged: (v) => setState(() => _weight = v),
        );
      case 2:
        return _buildSlider(
          value: _waist,
          min: 24,
          max: 55,
          divisions: 62,
          label: '${_waist.toStringAsFixed(1)}"',
          onChanged: (v) => setState(() => _waist = v),
        );
      case 3:
        return _buildSlider(
          value: _sleepHours,
          min: 3,
          max: 10,
          divisions: 28,
          label: '${_sleepHours.toStringAsFixed(1)} hrs',
          onChanged: (v) => setState(() => _sleepHours = v),
        );
      case 4:
        return _buildSlider(
          value: _weeklySteps.toDouble(),
          min: 5000,
          max: 100000,
          divisions: 19,
          label: '${(_weeklySteps / 1000).round()}K steps',
          onChanged: (v) => setState(() => _weeklySteps = v.round()),
        );
      case 5:
        return _buildSlider(
          value: _gutScore.toDouble(),
          min: 0,
          max: 500,
          divisions: 50,
          label: '$_gutScore / 500',
          onChanged: (v) => setState(() => _gutScore = v.round()),
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildSlider({
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String label,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.displayLarge?.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 24),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${min.round()}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                '${max.round()}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _nextStep() {
    if (_step == 0 && !_formKey.currentState!.validate()) return;
    if (_step < _steps.length - 1) {
      setState(() => _step++);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => IdentitySetupScreen(
            name: _nameController.text.trim(),
            weight: _weight,
            waist: _waist,
            sleepHours: _sleepHours,
            weeklySteps: _weeklySteps,
            gutScore: _gutScore,
          ),
        ),
      );
    }
  }
}

class _AuditStep {
  final String title;
  final String subtitle;
  final IconData icon;
  const _AuditStep(this.title, this.subtitle, this.icon);
}
