import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:vitalguard/core/widgets/alert_banner.dart';
import 'providers/home_provider.dart';
import 'widgets/greeting_header.dart';
import 'widgets/vitals_section.dart';
import 'widgets/environment_card.dart';
import 'widgets/weekly_activity.dart';
import 'package:vitalguard/features/home/data/environment_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  Future<void> _onRefresh(WidgetRef ref) async {
    ref.invalidate(environmentProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(activeAlertsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => _onRefresh(ref),
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GreetingHeader(),
                  const SizedBox(height: 24),
                  
                  if (alerts.isNotEmpty) ...[
                    AlertBanner(
                      message: alerts.first,
                      severity: AlertSeverity.warning,
                      onDismiss: () {},
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  const Text(
                    'Your Vitals',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const VitalsSection(),
                  
                  const SizedBox(height: 32),
                  const Text(
                    'Environment',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const EnvironmentCard(),
                  
                  const SizedBox(height: 32),
                  const Text(
                    'This Week',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const WeeklyActivity(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
