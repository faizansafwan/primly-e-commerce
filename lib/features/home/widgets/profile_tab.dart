import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.brandGreen.withValues(alpha: 0.1),
              border: Border.all(
                color: AppColors.brandGold,
                width: 3,
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 60,
              color: AppColors.brandGreen,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Welcome, User!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.brandGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'user@primly.com',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.brandGreen.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 40),
          _buildMenuItem(Icons.settings_outlined, 'Settings'),
          _buildMenuItem(Icons.help_outline_rounded, 'Help & Support'),
          _buildMenuItem(Icons.logout_rounded, 'Sign Out', isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, {bool isDestructive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.brandGreen.withValues(alpha: 0.05),
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.redAccent : AppColors.brandGreen,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isDestructive ? Colors.redAccent : AppColors.brandGreen,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: AppColors.brandGreen.withValues(alpha: 0.3),
        ),
        onTap: () {},
      ),
    );
  }
}