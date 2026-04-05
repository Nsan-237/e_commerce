import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../profile/controllers/profile_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ProfileController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF252525) : AppColors.cardBg;
    final titleColor = isDark ? Colors.white : AppColors.textPrimary;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: Obx(() => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // ─── Preferences ───────────────────
              _sectionLabel('preferences'.tr, titleColor),
              const SizedBox(height: 10),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.notifications_outlined,
                iconColor: AppColors.primary,
                iconColor: AppColors.primary,
                title: 'notifications'.tr,
                subtitle: ctrl.notificationsEnabled.value
                    ? 'notifications_enabled'.tr
                    : 'notifications_disabled'.tr,
                trailing: Switch(
                  value: ctrl.notificationsEnabled.value,
                  onChanged: ctrl.toggleNotifications,
                  activeThumbColor: AppColors.primary,
                ),
              ),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.dark_mode_outlined,
                icon: Icons.dark_mode_outlined,
                iconColor: const Color(0xFF553DC4),
                title: 'dark_mode'.tr,
                subtitle: ctrl.darkModeEnabled.value ? 'dark_active'.tr : 'light_active'.tr,
                trailing: Switch(
                  value: ctrl.darkModeEnabled.value,
                  onChanged: ctrl.toggleDarkMode,
                  activeThumbColor: AppColors.primary,
                ),
              ),

              const SizedBox(height: 20),
              
              // ─── Localisation ───────────────────
              _sectionLabel('localisation'.tr, titleColor),
              const SizedBox(height: 10),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.language_outlined,
                iconColor: AppColors.info,
                title: 'language'.tr,
                subtitle: 'choose_language'.tr,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ctrl.selectedLanguage.value,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.chevron_right, color: AppColors.textHint, size: 18),
                  ],
                ),
                onTap: ctrl.showLanguagePicker,
              ),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.currency_exchange,
                iconColor: AppColors.success,
                title: 'currency'.tr,
                subtitle: 'choose_currency'.tr,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ctrl.selectedCurrency.value,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.chevron_right, color: AppColors.textHint, size: 18),
                  ],
                ),
                onTap: ctrl.showCurrencyPicker,
              ),

              const SizedBox(height: 20),

              // ─── About ──────────────────────────
              _sectionLabel('about'.tr, titleColor),
              const SizedBox(height: 10),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.privacy_tip_outlined,
                iconColor: AppColors.warning,
                title: 'privacy'.tr,
                trailing: const Icon(Icons.chevron_right, color: AppColors.textHint, size: 18),
                onTap: () => _showInfoDialog(
                  title: 'Privacy Policy',
                  content:
                      'We value your privacy and are committed to protecting your personal data.\n\n'
                      '• We collect only the information necessary to provide our services.\n'
                      '• Your data is never sold to third parties.\n'
                      '• We use industry-standard encryption to protect your information.\n'
                      '• You may request deletion of your data at any time by contacting support.\n'
                      '• We use cookies and analytics to improve your experience.\n'
                      '• Push notifications are only sent with your explicit permission.\n\n'
                      'Last updated: March 2026.',
                ),
              ),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.description_outlined,
                iconColor: AppColors.accent,
                title: 'terms'.tr,
                trailing: const Icon(Icons.chevron_right, color: AppColors.textHint, size: 18),
                onTap: () => _showInfoDialog(
                  title: 'Terms of Service',
                  content:
                      'By using ShopEase, you agree to the following terms:\n\n'
                      '• You must be at least 13 years old to use this app.\n'
                      '• You are responsible for maintaining the security of your account.\n'
                      '• We reserve the right to suspend accounts that violate our policies.\n'
                      '• All purchases are subject to availability and price confirmation.\n'
                      '• Refunds are processed within 7-14 business days of approval.\n'
                      '• We may update these terms at any time with reasonable notice.\n\n'
                      'Last updated: March 2026.',
                ),
              ),

              _settingTile(
                cardColor: cardColor,
                titleColor: titleColor,
                icon: Icons.info_outline,
                iconColor: AppColors.textSecondary,
                title: 'version'.tr,
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'v1.0.0',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          )),
    );
  }

  Widget _sectionLabel(String label, Color color) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: color.withValues(alpha: 0.5),
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _settingTile({
    required Color cardColor,
    required Color titleColor,
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: titleColor,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  void _showInfoDialog({required String title, required String content}) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        content: SingleChildScrollView(
          child: Text(
            content,
            style: const TextStyle(fontSize: 14, height: 1.7),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: Get.back,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('close'.tr),
          ),
        ],
      ),
    );
  }
}
