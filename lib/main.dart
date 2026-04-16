import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/user_provider.dart';
import 'providers/daily_log_provider.dart';
import 'providers/workout_provider.dart';
import 'providers/phase_provider.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize services
  final storageService = StorageService();
  await storageService.init();

  final notificationService = NotificationService();
  await notificationService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider(storageService)),
        ChangeNotifierProvider(create: (_) => DailyLogProvider(storageService)),
        ChangeNotifierProvider(create: (_) => WorkoutProvider(storageService)),
        ChangeNotifierProvider(create: (_) => PhaseProvider(storageService)),
      ],
      child: const EliteProApp(),
    ),
  );
}
