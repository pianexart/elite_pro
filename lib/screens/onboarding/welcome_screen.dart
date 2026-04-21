import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../theme/app_colors.dart';
import 'baseline_audit_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = [
    _OnboardingPage(
      icon: Icons.bolt,
      title: 'Transform Your Health',
      subtitle: '16 weeks to become the elite version of yourself.',
      description:
          'A science-backed operating system that combines weight loss, gut health, sleep optimization, and time architecture — designed for professionals who demand results.',
      color: AppColors.primary,
    ),
    _OnboardingPage(
      icon: Icons.track_changes,
      title: '3 Core Pillars',
      subtitle: 'Body Composition · Gut Health · Cognitive Performance',
      description:
          'Each pillar compounds on the others. Fix your gut, improve your sleep. Optimize sleep, boost training recovery. Build muscle, elevate metabolism.',
      color: AppColors.pillarBody,
    ),
    _OnboardingPage(
      icon: Icons.trending_up,
      title: '4 Phases of Growth',
      subtitle: 'Foundation → Acceleration → Optimization → Elite',
      description:
          'Phase-gated progression prevents overwhelm. You only unlock the next level when you\u2019ve mastered the current one. No skipping ahead.',
      color: AppColors.phase2,
    ),
    _OnboardingPage(
      icon: Icons.timer,
      title: 'Built for Busy Professionals',
      subtitle: 'Every protocol fits inside < 60 minutes per day.',
      description:
          'Time-blocked schedules, 45-min workouts, 15-min weekly reviews, and batch-cooking systems. Efficiency is non-negotiable.',
      color: AppColors.accent,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -80,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [page.color.withOpacity(0.22), Colors.transparent],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: _goToAudit,
                    child: Text(
                      _currentPage == _pages.length - 1 ? '' : 'Skip',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _pages.length,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemBuilder: (context, index) {
                      final p = _pages[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                  width: 132,
                                  height: 132,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        p.color.withOpacity(0.35),
                                        p.color.withOpacity(0.08),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(34),
                                    border: Border.all(
                                      color: p.color.withOpacity(0.4),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: p.color.withOpacity(0.4),
                                        blurRadius: 30,
                                        offset: const Offset(0, 14),
                                      ),
                                    ],
                                  ),
                                  child: Icon(p.icon, size: 64, color: p.color),
                                )
                                .animate(key: ValueKey(index))
                                .scale(
                                  begin: const Offset(0.85, 0.85),
                                  end: const Offset(1, 1),
                                  duration: 500.ms,
                                  curve: Curves.easeOutBack,
                                )
                                .fadeIn(duration: 400.ms),
                            const SizedBox(height: 48),
                            Text(
                                  p.title,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.displayMedium,
                                  textAlign: TextAlign.center,
                                )
                                .animate(key: ValueKey('t$index'))
                                .fadeIn(duration: 400.ms, delay: 100.ms)
                                .slideY(begin: 0.2, end: 0),
                            const SizedBox(height: 12),
                            Text(
                                  p.subtitle,
                                  style: TextStyle(
                                    color: p.color,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                                .animate(key: ValueKey('s$index'))
                                .fadeIn(duration: 400.ms, delay: 180.ms),
                            const SizedBox(height: 24),
                            Text(
                                  p.description,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  textAlign: TextAlign.center,
                                )
                                .animate(key: ValueKey('d$index'))
                                .fadeIn(duration: 400.ms, delay: 260.ms),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      SmoothPageIndicator(
                        controller: _controller,
                        count: _pages.length,
                        effect: WormEffect(
                          dotHeight: 8,
                          dotWidth: 8,
                          activeDotColor: page.color,
                          dotColor: AppColors.bgInput,
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: page.color.withOpacity(0.45),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_currentPage < _pages.length - 1) {
                                _controller.nextPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                _goToAudit();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: page.color,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              _currentPage == _pages.length - 1
                                  ? 'Begin Your Transformation'
                                  : 'Next',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _goToAudit() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const BaselineAuditScreen()),
    );
  }
}

class _OnboardingPage {
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final Color color;
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.color,
  });
}
