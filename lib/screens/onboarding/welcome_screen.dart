import 'package:flutter/material.dart';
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
          'Phase-gated progression prevents overwhelm. You only unlock the next level when you\'ve mastered the current one. No skipping ahead.',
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
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _goToAudit,
                child: Text(
                  _currentPage == _pages.length - 1 ? '' : 'Skip',
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: page.color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Icon(page.icon, size: 64, color: page.color),
                        ),
                        const SizedBox(height: 48),
                        Text(
                          page.title,
                          style: Theme.of(context).textTheme.displayMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.subtitle,
                          style: TextStyle(
                            color: page.color,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          page.description,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicator + CTA
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: _pages.length,
                    effect: const WormEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.bgInput,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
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
                      child: Text(
                        _currentPage == _pages.length - 1
                            ? 'Begin Your Transformation'
                            : 'Next',
                      ),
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
