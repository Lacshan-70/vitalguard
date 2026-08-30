
import '../theme/app_colors.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'VitalGuard';

  static const Map<String, double> normalHeartRateRange = {
    'min': 60.0,
    'max': 100.0,
  };

  static const Map<String, double> normalSpO2Range = {
    'min': 95.0,
    'max': 100.0,
  };

  static const Map<String, double> normalTempRange = {
    'min': 36.1,
    'max': 37.2,
  };

  static const Map<int, Map<String, dynamic>> aqiLevels = {
    1: {'name': 'Good', 'color': AppColors.accent},
    2: {'name': 'Fair', 'color': AppColors.warning},
    3: {'name': 'Moderate', 'color': AppColors.warning},
    4: {'name': 'Poor', 'color': AppColors.danger},
    5: {'name': 'Very Poor', 'color': AppColors.danger},
  };
}
