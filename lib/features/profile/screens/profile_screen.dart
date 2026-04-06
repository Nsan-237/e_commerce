import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../../auth/controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Avatar with green online indicator
            Obx(() {
              final user = auth.currentUser.value;
              final avatarPath = user?.avatar ?? '';
              return Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryLight,
                      border: Border.all(
                          color: AppColors.primary.withAlpha(77), width: 3),
                      image: avatarPath.isNotEmpty
                          ? DecorationImage(
                              image: FileImage(File(avatarPath)),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: avatarPath.isEmpty
                        ? const Center(
                            child:
                                Text('👤', style: TextStyle(fontSize: 48)))
                        : null,
                  ),
                  // Green "online" dot
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFF22C55E),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF22C55E).withAlpha(100),
                            blurRadius: 6,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 12),
            // Name (reactive)
            Obx(() => Text(
                  auth.currentUser.value?.name ?? 'Guest',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w700),
                )),
            // Email
            Obx(() => Text(
                  auth.currentUser.value?.email ?? '',
                  style: const TextStyle(
                      color: AppColors.textSecondary, fontSize: 13),
                )),
            // Online status label
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF22C55E),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Online',
                  style: TextStyle(
                    color: Color(0xFF22C55E),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Menu Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _menuItem(
                    icon: Icons.person_outline,
                    title: 'My Account',
                    onTap: () => Get.toNamed(AppRoutes.editProfile),
                  ),
                  _menuItem(
                    icon: Icons.notifications_none_rounded,
                    title: 'Notifications',
                    onTap: () => Get.toNamed(AppRoutes.notifications),
                  ),
                  _menuItem(
                    icon: Icons.shopping_bag_outlined,
                    title: 'My Orders',
                    onTap: () => Get.toNamed(AppRoutes.orders),
                  ),
                  _menuItem(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () => Get.toNamed(AppRoutes.settings),
                  ),
                  _menuItem(
                    icon: Icons.help_outline_rounded,
                    title: 'Help Center',
                    onTap: () => Get.toNamed(AppRoutes.supportChat),
                  ),
                  const SizedBox(height: 16),
                  _menuItem(
                    icon: Icons.logout_rounded,
                    title: 'Log Out',
                    isDestructive: true,
                    onTap: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text('Log Out'),
                          content: const Text(
                              'Are you sure you want to log out?'),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          actions: [
                            TextButton(
                                onPressed: Get.back,
                                child: const Text('Cancel')),
                            TextButton(
                              onPressed: () {
                                Get.back();
                                auth.logout();
                              },
                              child: const Text('Log Out',
                                  style: TextStyle(color: AppColors.error)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Center(
              child: Text(
                'developed_by'.tr,
                style: const TextStyle(color: AppColors.textHint, fontSize: 11),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isDestructive
                    ? AppColors.error.withAlpha(26)
                    : AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  size: 20,
                  color:
                      isDestructive ? AppColors.error : AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(title,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: isDestructive
                        ? AppColors.error
                        : AppColors.textPrimary,
                  )),
            ),
            const Icon(Icons.chevron_right,
                color: AppColors.textHint, size: 20),
          ],
        ),
      ),
    );
  }
}
