import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.orbitron(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primary,
              child: Text(
                'JD',
                style: TextStyle(
                  fontSize: 32,
                  color: AppColors.background,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'John Doe',
              style: GoogleFonts.dmSans(
                color: AppColors.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'john.doe@example.com',
              style: GoogleFonts.dmSans(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 32),
            
            _buildCard(
              title: 'Personal Info',
              children: [
                _buildListTile('Age', '34'),
                const Divider(color: AppColors.divider, height: 1),
                _buildListTile('Blood Group', 'O+'),
                const Divider(color: AppColors.divider, height: 1),
                _buildListTile('Emergency Contact', '+1 234 567 890'),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildCard(
              title: 'Privacy Settings',
              children: [
                ListTile(
                  title: const Text('Privacy Controls', style: TextStyle(color: AppColors.textPrimary)),
                  subtitle: const Text('Manage data & processing', style: TextStyle(color: AppColors.textSecondary)),
                  trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  onTap: () {
                    context.push('/profile/privacy');
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildCard(
              title: 'Device',
              children: [
                const ListTile(
                  title: Text('Connected Device', style: TextStyle(color: AppColors.textPrimary)),
                  subtitle: Text('No device connected', style: TextStyle(color: AppColors.warning)),
                  trailing: Icon(Icons.bluetooth_disabled, color: AppColors.warning),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.background,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    child: const Text('Scan for Devices'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildCard(
              title: 'App Info',
              children: [
                _buildListTile('Version', '1.0.0'),
                const Divider(color: AppColors.divider, height: 1),
                ListTile(
                  title: const Text('About', style: TextStyle(color: AppColors.textPrimary)),
                  trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  onTap: () {},
                ),
                const Divider(color: AppColors.divider, height: 1),
                ListTile(
                  title: const Text('Licenses', style: TextStyle(color: AppColors.textPrimary)),
                  trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            OutlinedButton(
              onPressed: () {
                context.go('/login');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.danger,
                side: const BorderSide(color: AppColors.danger),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Log Out'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            title,
            style: GoogleFonts.dmSans(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildListTile(String title, String value) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      trailing: Text(value, style: const TextStyle(color: AppColors.textSecondary)),
    );
  }
}
