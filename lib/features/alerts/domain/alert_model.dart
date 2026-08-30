import 'package:flutter/material.dart';
import 'package:vitalguard/core/theme/app_colors.dart';

enum AlertSeverity { info, warning, critical }

enum AlertType { heatwave, pollution, cardiac, respiratory, flood, general }

class AlertModel {
  final String id;
  final String title;
  final String message;
  final AlertSeverity severity;
  final AlertType type;
  final DateTime timestamp;
  final bool isResolved;
  final String recommendedAction;

  const AlertModel({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.type,
    required this.timestamp,
    this.isResolved = false,
    required this.recommendedAction,
  });

  Color get severityColor {
    if (isResolved) return AppColors.accent;
    switch (severity) {
      case AlertSeverity.critical:
        return AppColors.danger;
      case AlertSeverity.warning:
        return AppColors.warning;
      case AlertSeverity.info:
        return AppColors.primary;
    }
  }

  IconData get severityIcon {
    if (isResolved) return Icons.check_circle_outline;
    switch (type) {
      case AlertType.heatwave:
        return Icons.wb_sunny;
      case AlertType.pollution:
        return Icons.cloud;
      case AlertType.cardiac:
        return Icons.favorite;
      case AlertType.respiratory:
        return Icons.air;
      case AlertType.flood:
        return Icons.water;
      case AlertType.general:
        return Icons.notifications;
    }
  }
}
