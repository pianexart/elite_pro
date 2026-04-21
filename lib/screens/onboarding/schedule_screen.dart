import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aurora_button.dart';
import '_onboarding_shell.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});
  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _hours = 60;
  int _wakeHour = 6;
  int _sleepHour = 22;

  @override
  Widget build(BuildContext context) {
    return OnboardingShell(
      step: 3,
      total: 4,
      title: 'How demanding is\nyour schedule?',
      subtitle:
          'We’ll shape workout length, meal frequency, and wind-down timing around this.',
      cta: AuroraButton(
        label: 'Build my plan',
        icon: Icons.auto_awesome_rounded,
        style: AuroraButtonStyle.elite,
        onPressed: () async {
          // await context.read<UserProvider>().setSchedule(
          //   workHours: _hours, wakeHour: _wakeHour, sleepHour: _sleepHour);
          // if (context.mounted) {
          //   Navigator.of(context).pushNamedAndRemoveUntil(
          //     '/home', (_) => false);
          // }
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SliderTile(
            label: 'Work hours / week',
            value: _hours.toDouble(),
            min: 30,
            max: 90,
            divisions: 12,
            suffix: 'hrs',
            onChanged: (v) => setState(() => _hours = v.round()),
            gradient: AppColors.aurora,
          ),
          const SizedBox(height: 18),
          _SliderTile(
            label: 'Wake time',
            value: _wakeHour.toDouble(),
            min: 4,
            max: 9,
            divisions: 10,
            suffix: ':00',
            onChanged: (v) => setState(() => _wakeHour = (v * 2).round() ~/ 2),
            gradient: AppColors.auroraSoft,
          ),
          const SizedBox(height: 18),
          _SliderTile(
            label: 'Target bedtime',
            value: _sleepHour.toDouble(),
            min: 20,
            max: 24,
            divisions: 8,
            suffix: ':00',
            onChanged: (v) => setState(() => _sleepHour = (v * 2).round() ~/ 2),
            gradient: AppColors.sunset,
          ),
        ],
      ),
    );
  }
}

class _SliderTile extends StatelessWidget {
  const _SliderTile({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.suffix,
    required this.onChanged,
    required this.gradient,
  });
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String suffix;
  final ValueChanged<double> onChanged;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bgElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: t.titleMedium)),
              ShaderMask(
                shaderCallback: (b) => gradient.createShader(b),
                child: Text(
                  '${value.toStringAsFixed(0)} $suffix',
                  style: t.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 6,
              activeTrackColor: AppColors.accent,
              inactiveTrackColor: AppColors.bgRaised,
              thumbColor: Colors.white,
              overlayColor: AppColors.accent.withOpacity(0.15),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
