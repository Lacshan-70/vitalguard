import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/environment_model.dart';

class EnvironmentRepository {
  Future<EnvironmentModel> getCurrentEnvironment() async {
    await Future.delayed(const Duration(seconds: 1));
    return EnvironmentModel(
      aqi: 142,
      aqiCategory: 'Unhealthy for Sensitive Groups',
      temperature: 38.0,
      humidity: 65,
      heatIndex: 42.0,
      timestamp: DateTime.now(),
    );
  }
}

final environmentRepositoryProvider = Provider<EnvironmentRepository>((ref) {
  return EnvironmentRepository();
});

final environmentProvider = FutureProvider<EnvironmentModel>((ref) {
  final repository = ref.watch(environmentRepositoryProvider);
  return repository.getCurrentEnvironment();
});
