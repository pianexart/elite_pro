import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'theme/app_colors.dart';
import 'providers/user_provider.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/training/training_screen.dart';
import 'screens/training/workout_player_screen.dart';
import 'screens/nutrition/nutrition_screen.dart';
import 'screens/nutrition/meal_plan_screen.dart';
import 'screens/sleep/sleep_screen.dart';
import 'screens/sleep/wind_down_timer_screen.dart';
import 'screens/gut_health/gut_health_screen.dart';
import 'screens/mindset/mindset_screen.dart';
import 'screens/review/weekly_review_screen.dart';
import 'screens/profile/profile_screen.dart';

class EliteProApp extends StatelessWidget {
  const EliteProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elite Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: Consumer<UserProvider>(
        builder: (context, userProvider, _) {
          if (userProvider.isLoading) return const _SplashScreen();
          if (!userProvider.isOnboarded) return const WelcomeScreen();
          return const DashboardScreen();
        },
      ),
      routes: {
        '/dashboard': (_) => const DashboardScreen(),
        '/training': (_) => const TrainingScreen(),
        '/nutrition': (_) => const NutritionScreen(),
        '/meal-plan': (_) => const MealPlanScreen(),
        '/sleep': (_) => const SleepScreen(),
        '/wind-down': (_) => const WindDownTimerScreen(),
        '/gut-health': (_) => const GutHealthScreen(),
        '/mindset': (_) => const MindsetScreen(),
        '/weekly-review': (_) => const WeeklyReviewScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.center,
                child:
                    Container(
                          width: 440,
                          height: 440,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.primary.withOpacity(0.28),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scale(
                          begin: const Offset(0.85, 0.85),
                          end: const Offset(1.15, 1.15),
                          duration: 2200.ms,
                          curve: Curves.easeInOut,
                        ),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.14),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF8B83FF),
                            Color(0xFF6C63FF),
                            Color(0xFF3F3D9E),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.55),
                            blurRadius: 32,
                            offset: const Offset(0, 14),
                          ),
                        ],
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.bolt,
                        size: 62,
                        color: Colors.white,
                      ),
                    )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1.08, 1.08),
                      duration: 1100.ms,
                      curve: Curves.easeInOut,
                    )
                    .shimmer(
                      duration: 2400.ms,
                      color: Colors.white.withOpacity(0.35),
                    ),
                const SizedBox(height: 28),
                const Text(
                      'ELITE PRO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 6,
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
                const SizedBox(height: 8),
                Text(
                  'Total Transformation System',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.4,
                  ),
                ).animate().fadeIn(duration: 700.ms, delay: 200.ms),
                const SizedBox(height: 42),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child:
                          Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              )
                              .animate(
                                onPlay: (c) => c.repeat(reverse: true),
                                delay: (i * 180).ms,
                              )
                              .fadeIn(duration: 500.ms)
                              .scale(
                                begin: const Offset(0.6, 0.6),
                                end: const Offset(1.2, 1.2),
                                duration: 500.ms,
                              ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
