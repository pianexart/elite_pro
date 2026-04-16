// import 'package:health/health.dart';

// class HealthService {
//   final Health _health = Health();
//   bool _isAuthorized = false;

//   static const List<HealthDataType> _types = [
//     HealthDataType.STEPS,
//     HealthDataType.HEART_RATE,
//     HealthDataType.SLEEP_ASLEEP,
//     HealthDataType.SLEEP_IN_BED,
//     HealthDataType.WEIGHT,
//     HealthDataType.HEART_RATE_VARIABILITY_SDNN,
//   ];

//   Future<bool> requestAuthorization() async {
//     try {
//       _isAuthorized = await _health.requestAuthorization(
//         _types,
//         permissions: _types.map((_) => HealthDataAccess.READ).toList(),
//       );
//       return _isAuthorized;
//     } catch (e) {
//       return false;
//     }
//   }

//   Future<int> getStepsToday() async {
//     if (!_isAuthorized) return 0;
//     try {
//       final now = DateTime.now();
//       final midnight = DateTime(now.year, now.month, now.day);
//       final steps = await _health.getTotalStepsInInterval(midnight, now);
//       return steps ?? 0;
//     } catch (e) {
//       return 0;
//     }
//   }

//   Future<double?> getLatestWeight() async {
//     if (!_isAuthorized) return null;
//     try {
//       final now = DateTime.now();
//       final weekAgo = now.subtract(const Duration(days: 7));
//       final data = await _health.getHealthDataFromTypes(
//         types: [HealthDataType.WEIGHT],
//         startTime: weekAgo,
//         endTime: now,
//       );
//       if (data.isEmpty) return null;
//       final latest = data.last;
//       return (latest.value as NumericHealthValue).numericValue.toDouble();
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<double?> getLatestHRV() async {
//     if (!_isAuthorized) return null;
//     try {
//       final now = DateTime.now();
//       final dayAgo = now.subtract(const Duration(days: 1));
//       final data = await _health.getHealthDataFromTypes(
//         types: [HealthDataType.HEART_RATE_VARIABILITY_SDNN],
//         startTime: dayAgo,
//         endTime: now,
//       );
//       if (data.isEmpty) return null;
//       return (data.last.value as NumericHealthValue).numericValue.toDouble();
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<double?> getSleepHoursLastNight() async {
//     if (!_isAuthorized) return null;
//     try {
//       final now = DateTime.now();
//       final yesterday = now.subtract(const Duration(hours: 18));
//       final data = await _health.getHealthDataFromTypes(
//         types: [HealthDataType.SLEEP_ASLEEP],
//         startTime: yesterday,
//         endTime: now,
//       );
//       if (data.isEmpty) return null;
//       double totalMinutes = 0;
//       for (final point in data) {
//         totalMinutes += point.dateTo
//             .difference(point.dateFrom)
//             .inMinutes
//             .toDouble();
//       }
//       return totalMinutes / 60.0;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<Map<String, dynamic>> getDailySummary() async {
//     return {
//       'steps': await getStepsToday(),
//       'weight': await getLatestWeight(),
//       'hrv': await getLatestHRV(),
//       'sleepHours': await getSleepHoursLastNight(),
//     };
//   }
// }
