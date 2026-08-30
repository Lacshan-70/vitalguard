import 'package:flutter/material.dart';
import 'package:vitalguard/core/theme/app_colors.dart';

class WeeklyActivity extends StatelessWidget {
  const WeeklyActivity({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final weekDays = List.generate(7, (index) {
      final date = today.subtract(Duration(days: today.weekday - 1 - index));
      return date;
    });

    final mockActivity = [8500, 9200, 7800, 10500, 6400, 11000, 5000];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(7, (index) {
          final date = weekDays[index];
          final isToday = date.day == today.day && date.month == today.month;
          final steps = mockActivity[index];
          
          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isToday ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isToday ? AppColors.primary : AppColors.textSecondary.withOpacity(0.1),
              ),
            ),
            child: Column(
              children: [
                Text(
                  _getWeekdayStr(date.weekday),
                  style: TextStyle(
                    color: isToday ? AppColors.primary : AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isToday ? AppColors.primary : Colors.transparent,
                  ),
                  child: Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: isToday ? AppColors.background : AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  steps > 8000 ? 'Active' : steps.toString(),
                  style: TextStyle(
                    color: steps > 8000 ? AppColors.accent : AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  String _getWeekdayStr(int weekday) {
    switch (weekday) {
      case 1: return 'MON';
      case 2: return 'TUE';
      case 3: return 'WED';
      case 4: return 'THU';
      case 5: return 'FRI';
      case 6: return 'SAT';
      case 7: return 'SUN';
      default: return '';
    }
  }
}
