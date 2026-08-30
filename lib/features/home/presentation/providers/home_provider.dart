import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/vitals_repository.dart';
import '../../data/environment_repository.dart';

final activeAlertsProvider = Provider<List<String>>((ref) {
  final vitalsAsync = ref.watch(vitalsStreamProvider);
  final envAsync = ref.watch(environmentProvider);
  
  List<String> alerts = [];

  envAsync.whenData((env) {
    if (env.aqi > 100) {
      alerts.add('High AQI Alert: Air quality is poor (${env.aqi}).');
    }
    if (env.temperature > 37.5) {
      alerts.add('Heatwave Warning: High temperature (${env.temperature}°C).');
    }
  });

  vitalsAsync.whenData((vitals) {
    if (vitals.heartRate > 100) {
      alerts.add('High Heart Rate Detected: ${vitals.heartRate} bpm.');
    }
    if (vitals.bodyTemp > 37.5) {
      alerts.add('Fever Alert: Body temp is ${vitals.bodyTemp.toStringAsFixed(1)}°C.');
    }
  });

  return alerts;
});
