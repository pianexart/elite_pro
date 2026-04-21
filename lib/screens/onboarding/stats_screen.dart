import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aurora_button.dart';
import 'schedule_screen.dart';
import '_onboarding_shell.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});
  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final _age = TextEditingController();
  final _weight = TextEditingController();
  final _height = TextEditingController();
  String _sex = 'male';

  bool get _valid =>
      _age.text.isNotEmpty &&
      _weight.text.isNotEmpty &&
      _height.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return OnboardingShell(
      step: 2,
      total: 4,
      title: 'Tell us about\nyour body.',
      subtitle:
          'We use these to calibrate your calories, protein, and training loads.',
      cta: AuroraButton(
        label: 'Continue',
        icon: Icons.arrow_forward_rounded,
        onPressed: !_valid
            ? null
            : () {
                // context.read<UserProvider>().setStats(
                //   age: int.parse(_age.text),
                //   weightKg: double.parse(_weight.text),
                //   heightCm: double.parse(_height.text),
                //   sex: _sex);
                // Navigator.push(context, MaterialPageRoute(
                //   builder: (_) => const ScheduleScreen()));
              },
      ),
      child: Column(
        children: [
          _SexToggle(value: _sex, onChanged: (v) => setState(() => _sex = v)),
          const SizedBox(height: 18),
          _Field(
            label: 'Age',
            suffix: 'yrs',
            controller: _age,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          _Field(
            label: 'Weight',
            suffix: 'kg',
            controller: _weight,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          _Field(
            label: 'Height',
            suffix: 'cm',
            controller: _height,
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }
}

class _SexToggle extends StatelessWidget {
  const _SexToggle({required this.value, required this.onChanged});
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget opt(String v, String label, IconData icon) {
      final sel = value == v;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(v),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              gradient: sel ? AppColors.aurora : null,
              color: sel ? null : AppColors.bgElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: sel ? Colors.transparent : AppColors.borderSoft,
              ),
              boxShadow: sel
                  ? [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: -4,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: sel ? Colors.white : AppColors.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: sel ? Colors.white : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        opt('male', 'Male', Icons.male_rounded),
        const SizedBox(width: 10),
        opt('female', 'Female', Icons.female_rounded),
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.suffix,
    required this.controller,
    required this.onChanged,
  });
  final String label;
  final String suffix;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: TextInputType.number,
      style: Theme.of(context).textTheme.titleLarge,
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        suffixStyle: Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}
