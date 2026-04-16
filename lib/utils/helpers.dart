import 'package:intl/intl.dart';

class Helpers {
  /// Format a date as "Mon, Jan 15"
  static String formatShortDate(DateTime date) {
    return DateFormat('E, MMM d').format(date);
  }

  /// Format a date as "January 15, 2025"
  static String formatLongDate(DateTime date) {
    return DateFormat('MMMM d, y').format(date);
  }

  /// Format duration as "45 min" or "1h 15m"
  static String formatDuration(int minutes) {
    if (minutes < 60) return '${minutes} min';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  /// Format seconds as "MM:SS"
  static String formatTimer(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  /// Get greeting based on time of day
  static String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  /// Check if today is a training day (Mon, Tue, Thu, Fri)
  static bool isTrainingDay([DateTime? date]) {
    final d = date ?? DateTime.now();
    return d.weekday == 1 || d.weekday == 2 || d.weekday == 4 || d.weekday == 5;
  }

  /// Check if today is a rest day (Wed, Sat, Sun)
  static bool isRestDay([DateTime? date]) => !isTrainingDay(date);

  /// Check if a given week is a deload week
  static bool isDeloadWeek(int weekNumber) {
    return weekNumber == 4 || weekNumber == 8;
  }

  /// Get phase number from week number
  static int phaseFromWeek(int week) {
    if (week <= 4) return 1;
    if (week <= 8) return 2;
    if (week <= 12) return 3;
    return 4;
  }

  /// Calculate date key for storage
  static String dateKey(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  /// Clamp a value between min and max
  static double clampDouble(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }
}
