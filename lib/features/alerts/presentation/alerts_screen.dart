import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:vitalguard/features/alerts/domain/alert_model.dart';
import 'package:google_fonts/google_fonts.dart';

final alertFilterProvider = StateProvider<AlertSeverity?>((ref) => null);

final mockAlertsProvider = Provider<List<AlertModel>>((ref) {
  return [
    AlertModel(
      id: '1',
      title: 'Heatwave Warning',
      message: 'Temperatures expected to exceed 40°C today. Stay hydrated.',
      severity: AlertSeverity.critical,
      type: AlertType.heatwave,
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      recommendedAction: 'Stay indoors, drink plenty of water.',
    ),
    AlertModel(
      id: '2',
      title: 'High AQI',
      message: 'Air Quality Index is 180 (Unhealthy).',
      severity: AlertSeverity.warning,
      type: AlertType.pollution,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      recommendedAction: 'Wear a mask if going outside.',
    ),
    AlertModel(
      id: '3',
      title: 'Elevated Heart Rate',
      message: 'Heart rate spiked to 125 bpm while resting.',
      severity: AlertSeverity.critical,
      type: AlertType.cardiac,
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      recommendedAction: 'Take a moment to relax and breathe.',
    ),
    AlertModel(
      id: '4',
      title: 'SpO2 Drop',
      message: 'Blood oxygen dropped below 95%.',
      severity: AlertSeverity.warning,
      type: AlertType.respiratory,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      recommendedAction: 'Check posture and take deep breaths.',
    ),
    AlertModel(
      id: '5',
      title: 'Flood Advisory',
      message: 'Heavy rain expected in your area. Potential for flooding.',
      severity: AlertSeverity.info,
      type: AlertType.flood,
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      recommendedAction: 'Stay tuned to local weather updates.',
    ),
    AlertModel(
      id: '6',
      title: 'Cardiac Rhythm Stabilized',
      message: 'Heart rate returned to normal resting range.',
      severity: AlertSeverity.info,
      type: AlertType.cardiac,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isResolved: true,
      recommendedAction: 'Continue monitoring.',
    ),
  ];
});

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(alertFilterProvider);
    final alerts = ref.watch(mockAlertsProvider).where((alert) {
      if (filter == null) return true;
      return alert.severity == filter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Alerts & Warnings',
          style: GoogleFonts.orbitron(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip(context, ref, 'All', null, filter),
                  const SizedBox(width: 8),
                  _buildFilterChip(context, ref, 'Critical', AlertSeverity.critical, filter),
                  const SizedBox(width: 8),
                  _buildFilterChip(context, ref, 'Warning', AlertSeverity.warning, filter),
                  const SizedBox(width: 8),
                  _buildFilterChip(context, ref, 'Info', AlertSeverity.info, filter),
                ],
              ),
            ),
          ),
          Expanded(
            child: alerts.isEmpty
                ? const Center(
                    child: Text(
                      'No alerts found',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    itemCount: alerts.length,
                    itemBuilder: (context, index) {
                      final alert = alerts[index];
                      return _buildAlertCard(alert);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
      BuildContext context, WidgetRef ref, String label, AlertSeverity? severity, AlertSeverity? currentFilter) {
    final isSelected = currentFilter == severity;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        ref.read(alertFilterProvider.notifier).state = severity;
      },
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.primary.withOpacity(0.2),
      checkmarkColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.cardBorder,
        ),
      ),
    );
  }

  Widget _buildAlertCard(AlertModel alert) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: alert.severityColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                alert.severityIcon,
                color: alert.severityColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          alert.title,
                          style: GoogleFonts.dmSans(
                            color: alert.isResolved ? AppColors.textSecondary : AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        _formatTime(alert.timestamp),
                        style: GoogleFonts.dmSans(
                          color: AppColors.textTertiary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    alert.message,
                    style: GoogleFonts.dmSans(
                      color: alert.isResolved ? AppColors.textTertiary : AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.primary,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            alert.recommendedAction,
                            style: GoogleFonts.dmSans(
                              color: AppColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }
}
