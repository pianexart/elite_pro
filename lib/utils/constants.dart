class AppConstants {
  // Program structure
  static const int totalWeeks = 16;
  static const int phasesCount = 4;
  static const int weeksPerPhase = 4;
  static const int trainingDaysPerWeek = 4;
  static const int deloadWeek1 = 4;
  static const int deloadWeek2 = 8;

  // Nutrition targets from the PDF
  static const double proteinPerLb = 0.8; // grams per lb bodyweight
  static const double waterOzPerLb = 0.5; // oz per lb bodyweight
  static const int minimumFiberG = 37;
  static const int plantSpeciesWeeklyTarget = 30;

  // Training
  static const double progressiveOverloadPercent = 0.03; // 3% every 2 weeks
  static const int compoundRestSeconds = 90;
  static const int isolationRestSeconds = 60;
  static const int emergency20Minutes = 20;

  // Sleep
  static const double targetSleepHours = 7.5;
  static const double targetSleepEfficiency = 0.85;
  static const int windDownMinutes = 90;
  static const int caffeineDeadlineHour = 14; // 2 PM
  static const int windDownStartHour = 20; // 8:30 PM
  static const int lightsOutHour = 22; // 10 PM
  static const double targetRoomTempF = 67;

  // Steps
  static const int dailyStepsTarget = 8000;
  static const int weeklyStepsTarget = 56000;

  // Fasting
  static const int fastingHours = 14;
  static const int eatingWindowHours = 10;

  // Weekly review
  static const int werDayOfWeek = DateTime.sunday;
  static const int werHour = 18; // 6 PM Sunday
  static const int werDurationMinutes = 15;

  // Phase gate pass threshold
  static const double phaseGatePassRate = 0.80; // 80% criteria met

  // Storage keys
  static const String keyUserProfile = 'user_profile';
  static const String keyCurrentPhase = 'currentPhase';
  static const String keyCurrentWeek = 'currentWeek';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyHealthSyncEnabled = 'health_sync_enabled';
}
