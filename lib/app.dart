import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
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
          if (userProvider.isLoading) {
            return const _SplashScreen();
          }
          if (!userProvider.isOnboarded) {
            return const WelcomeScreen();
          }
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
      backgroundColor: const Color(0xFF0A0E21),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF3F3D9E)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.bolt, size: 56, color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text(
              'ELITE PRO',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 32),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(Color(0xFF6C63FF)),
            ),
          ],
        ),
      ),
    );
  }
}
