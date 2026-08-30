import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:vitalguard/core/widgets/vitals_gauge.dart';
import '../../data/vitals_repository.dart';

class VitalsSection extends ConsumerWidget {
  const VitalsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vitalsAsync = ref.watch(vitalsStreamProvider);

    return vitalsAsync.when(
      data: (vitals) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildGaugeCard(
                child: VitalsGauge(
                  label: 'Heart Rate',
                  value: vitals.heartRate.toDouble(),
                  maxValue: 200,
                  unit: 'bpm',
                  icon: Icons.favorite,
                  color: vitals.isHeartRateNormal ? AppColors.accent : AppColors.danger,
                ),
              ),
              const SizedBox(width: 16),
              _buildGaugeCard(
                child: VitalsGauge(
                  label: 'SpO2',
                  value: vitals.spO2.toDouble(),
                  maxValue: 100,
                  unit: '%',
                  icon: Icons.air,
                  color: vitals.isSpO2Normal ? AppColors.primary : AppColors.danger,
                ),
              ),
              const SizedBox(width: 16),
              _buildGaugeCard(
                child: VitalsGauge(
                  label: 'Body Temp',
                  value: vitals.bodyTemp,
                  maxValue: 42,
                  unit: '°C',
                  icon: Icons.thermostat,
                  color: vitals.isTempNormal ? AppColors.accent : AppColors.warning,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
      error: (err, stack) => Text('Error: $err', style: const TextStyle(color: AppColors.danger)),
    );
  }

  Widget _buildGaugeCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.2)),
      ),
      child: child,
    );
  }
}
