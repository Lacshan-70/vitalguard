import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

final onDeviceProcessingProvider = StateProvider<bool>((ref) => true);
final localDataOnlyProvider = StateProvider<bool>((ref) => false);
final dataRetentionProvider = StateProvider<String>((ref) => '30 days');

class PrivacySettingsScreen extends ConsumerWidget {
  const PrivacySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onDeviceProcessing = ref.watch(onDeviceProcessingProvider);
    final localDataOnly = ref.watch(localDataOnlyProvider);
    final dataRetention = ref.watch(dataRetentionProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Privacy Settings',
          style: GoogleFonts.orbitron(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(height: 8),
          Text(
            'Your data is encrypted by default. Use these settings to further control how your health data is handled.',
            style: GoogleFonts.dmSans(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          
          SwitchListTile(
            title: const Text('On-Device AI Processing', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text(
              'Process health alerts locally. Disabling this sends anonymized data to our secure servers for better accuracy.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            value: onDeviceProcessing,
            activeColor: AppColors.primary,
            onChanged: (val) => ref.read(onDeviceProcessingProvider.notifier).state = val,
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(color: AppColors.divider),
          
          SwitchListTile(
            title: const Text('Local Data Storage Only', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text(
              'Keep all health history on this device. You will lose data if you uninstall the app or lose the device.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            value: localDataOnly,
            activeColor: AppColors.primary,
            onChanged: (val) => ref.read(localDataOnlyProvider.notifier).state = val,
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(color: AppColors.divider),
          
          ListTile(
            title: const Text('Data Retention Period', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text(
              'How long we keep your data on the server (if synced).',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            trailing: DropdownButton<String>(
              value: dataRetention,
              dropdownColor: AppColors.surfaceLight,
              style: const TextStyle(color: AppColors.primary),
              underline: const SizedBox(),
              items: ['7 days', '30 days', '90 days']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  ref.read(dataRetentionProvider.notifier).state = val;
                }
              },
            ),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(color: AppColors.divider),
          const SizedBox(height: 32),
          
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download),
            label: const Text('Export My Data'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              foregroundColor: AppColors.primary,
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
          const SizedBox(height: 16),
          
          OutlinedButton.icon(
            onPressed: () {
              _showDeleteConfirmation(context);
            },
            icon: const Icon(Icons.delete_forever),
            label: const Text('Delete All Data'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.danger,
              side: const BorderSide(color: AppColors.danger),
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete All Data?', style: TextStyle(color: AppColors.textPrimary)),
        content: const Text(
          'This action cannot be undone. All your health data will be permanently deleted from this device and our servers.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.primary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle delete
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
