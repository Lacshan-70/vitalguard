import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/vitals_model.dart';

class VitalsRepository {
  final _random = Random();

  Stream<VitalsModel> getVitalsStream() async* {
    while (true) {
      await Future.delayed(const Duration(seconds: 3));
      yield VitalsModel(
        heartRate: 68 + _random.nextInt(11), // 68-78
        spO2: 96 + _random.nextInt(4), // 96-99
        bodyTemp: 36.5 + (_random.nextDouble() * 0.5), // 36.5-37.0
        timestamp: DateTime.now(),
      );
    }
  }

  Future<List<VitalsModel>> getVitalsHistory(int days) async {
    await Future.delayed(const Duration(seconds: 1));
    return List.generate(days, (index) {
      return VitalsModel(
        heartRate: 68 + _random.nextInt(11),
        spO2: 96 + _random.nextInt(4),
        bodyTemp: 36.5 + (_random.nextDouble() * 0.5),
        timestamp: DateTime.now().subtract(Duration(days: index)),
      );
    });
  }
}

final vitalsRepositoryProvider = Provider<VitalsRepository>((ref) {
  return VitalsRepository();
});

final vitalsStreamProvider = StreamProvider<VitalsModel>((ref) {
  final repository = ref.watch(vitalsRepositoryProvider);
  return repository.getVitalsStream();
});
