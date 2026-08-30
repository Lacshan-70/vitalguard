import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum AlertSeverity { info, warning, critical }

class AlertBanner extends StatelessWidget {
  final String message;
  final AlertSeverity severity;
  final VoidCallback onDismiss;

  const AlertBanner({
    Key? key,
    required this.message,
    required this.severity,
    required this.onDismiss,
  }) : super(key: key);

  Color get _color {
    switch (severity) {
      case AlertSeverity.info:
        return AppColors.primary;
      case AlertSeverity.warning:
        return AppColors.warning;
      case AlertSeverity.critical:
        return AppColors.danger;
    }
  }

  IconData get _icon {
    switch (severity) {
      case AlertSeverity.info:
        return Icons.info_outline_rounded;
      case AlertSeverity.warning:
        return Icons.warning_amber_rounded;
      case AlertSeverity.critical:
        return Icons.error_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _color.withOpacity(0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_icon, color: _color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onDismiss,
            child: Icon(Icons.close_rounded, color: AppColors.textSecondary, size: 20),
          ),
        ],
      ),
    );
  }
}
