import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_colors.dart';

class WindDownTimerScreen extends StatefulWidget {
  const WindDownTimerScreen({super.key});

  @override
  State<WindDownTimerScreen> createState() => _WindDownTimerScreenState();
}

class _WindDownTimerScreenState extends State<WindDownTimerScreen> {
  static const int _totalSeconds = 90 * 60;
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
    if (elapsed < 30 * 60) return 'Phase 1 · Electronic Cutoff';
    if (elapsed < 60 * 60) return 'Phase 2 · Wind-Down Activities';
    return 'Phase 3 · Final Preparation';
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
    final phaseColor = _currentPhaseColor;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Wind-Down Timer'),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.center,
                child:
                    Container(
                          width: 420,
                          height: 420,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                phaseColor.withOpacity(0.28),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scale(
                          begin: const Offset(0.9, 0.9),
                          end: const Offset(1.1, 1.1),
                          duration: 4000.ms,
                          curve: Curves.easeInOut,
                        ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: phaseColor.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: phaseColor.withOpacity(0.35)),
                  ),
                  child: Text(
                    _currentPhaseLabel,
                    style: TextStyle(
                      color: phaseColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: 260,
                  height: 260,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 260,
                        height: 260,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              phaseColor.withOpacity(0.18),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 500),
                        builder: (_, v, __) => CustomPaint(
                          size: const Size(240, 240),
                          painter: _TimerRingPainter(
                            progress: v,
                            color: phaseColor,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _timeDisplay,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 52,
                              fontWeight: FontWeight.w800,
                              fontFeatures: [FontFeature.tabularFigures()],
                              letterSpacing: -1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'remaining',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: 220,
                  height: 56,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: (_running ? AppColors.error : phaseColor)
                              .withOpacity(0.4),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: _startStop,
                      icon: Icon(
                        _running
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(_running ? 'Pause' : 'Start'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _running
                            ? AppColors.error
                            : phaseColor,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _remaining < _totalSeconds ? 1 : 0,
                  child: TextButton.icon(
                    onPressed: () => setState(() {
                      _timer?.cancel();
                      _running = false;
                      _remaining = _totalSeconds;
                    }),
                    icon: const Icon(
                      Icons.refresh,
                      size: 16,
                      color: AppColors.textMuted,
                    ),
                    label: const Text(
                      'Reset',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  _TimerRingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 12) / 2;
    final bg = Paint()
      ..color = AppColors.bgInput
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bg);
    if (progress <= 0) return;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final fg = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
        colors: [color.withOpacity(0.5), color],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, fg);
  }

  @override
  bool shouldRepaint(covariant _TimerRingPainter old) =>
      old.progress != progress || old.color != color;
}
