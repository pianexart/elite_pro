import 'dart:async';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class WindDownTimerScreen extends StatefulWidget {
  const WindDownTimerScreen({super.key});

  @override
  State<WindDownTimerScreen> createState() => _WindDownTimerScreenState();
}

class _WindDownTimerScreenState extends State<WindDownTimerScreen> {
  static const int _totalSeconds = 90 * 60; // 90 min
  int _remaining = 90 * 60;
  Timer? _timer;
  bool _running = false;

  void _startStop() {
    if (_running) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (_remaining > 0) {
          setState(() => _remaining--);
        } else {
          _timer?.cancel();
          setState(() => _running = false);
        }
      });
    }
    setState(() => _running = !_running);
  }

  String get _timeDisplay {
    final h = _remaining ~/ 3600;
    final m = (_remaining % 3600) ~/ 60;
    final s = _remaining % 60;
    if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}m';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String get _currentPhaseLabel {
    final elapsed = _totalSeconds - _remaining;
    if (elapsed < 30 * 60) return 'Phase 1: Electronic Cutoff';
    if (elapsed < 60 * 60) return 'Phase 2: Wind-Down Activities';
    return 'Phase 3: Final Preparation';
  }

  Color get _currentPhaseColor {
    final elapsed = _totalSeconds - _remaining;
    if (elapsed < 30 * 60) return AppColors.warning;
    if (elapsed < 60 * 60) return AppColors.pillarMind;
    return AppColors.primary;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1.0 - (_remaining / _totalSeconds);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('Wind-Down Timer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _currentPhaseLabel,
              style: TextStyle(
                color: _currentPhaseColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 240,
              height: 240,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 240,
                    height: 240,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 12,
                      backgroundColor: AppColors.bgInput,
                      valueColor: AlwaysStoppedAnimation(_currentPhaseColor),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _timeDisplay,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                      const Text(
                        'remaining',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: 200,
              height: 56,
              child: ElevatedButton(
                onPressed: _startStop,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _running
                      ? AppColors.error
                      : AppColors.primary,
                ),
                child: Text(_running ? 'Pause' : 'Start'),
              ),
            ),
            const SizedBox(height: 16),
            if (_running)
              TextButton(
                onPressed: () => setState(() {
                  _timer?.cancel();
                  _running = false;
                  _remaining = _totalSeconds;
                }),
                child: const Text(
                  'Reset',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
