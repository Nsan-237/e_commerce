import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../profile/controllers/profile_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileCtrl = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Obx(() => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _settingTile(
                icon: Icons.notifications_outlined,
                title: 'Push Notifications',
                trailing: Switch(
                  value: profileCtrl.notificationsEnabled.value,
                  onChanged: profileCtrl.toggleNotifications,
                  activeThumbColor: AppColors.primary,
                ),
              ),
              _settingTile(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                trailing: Switch(
                  value: profileCtrl.darkModeEnabled.value,
                  onChanged: profileCtrl.toggleDarkMode,
                  activeThumbColor: AppColors.primary,
                ),
              ),
              _settingTile(
                icon: Icons.language_outlined,
                title: 'Language',
                trailing: const Text('English', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              ),
              _settingTile(
                icon: Icons.currency_exchange,
                title: 'Currency',
                trailing: const Text('USD (\$)', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              ),
              const SizedBox(height: 20),
              const Text('About', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              _settingTile(icon: Icons.privacy_tip_outlined, title: 'Privacy Policy'),
              _settingTile(icon: Icons.description_outlined, title: 'Terms of Service'),
              _settingTile(icon: Icons.info_outline, title: 'App Version', trailing: const Text('1.0.0', style: TextStyle(color: AppColors.textHint))),
            ],
          )),
    );
  }

  Widget _settingTile({required IconData icon, required String title, Widget? trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
