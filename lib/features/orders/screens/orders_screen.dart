import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../controllers/order_controller.dart';
import '../../profile/controllers/profile_controller.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OrderController>();

    return Scaffold(
      appBar: AppBar(title: Text('orders'.tr)),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }

        if (ctrl.orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('📦', style: TextStyle(fontSize: 80)),
                const SizedBox(height: 16),
                const Text('No orders yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                const Text('Place your first order!', style: TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: ctrl.orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (_, i) {
            final order = ctrl.orders[i];
            return GestureDetector(
              onTap: () {
                ctrl.selectOrder(order);
                Get.toNamed(AppRoutes.orderDetail);
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order.id, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                        _statusBadge(order.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('${order.items.length} ' + 'items'.tr + ' • ${Get.find<ProfileController>().formatPrice(order.totalAmount)}',
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(_dateStr(order.createdAt),
                        style: const TextStyle(color: AppColors.textHint, fontSize: 12)),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _statusBadge(String status) {
    Color bg;
    Color fg;
    switch (status) {
      case 'Delivered':
        bg = AppColors.success.withValues(alpha: 0.1);
        fg = AppColors.success;
        break;
      case 'Shipped':
        bg = AppColors.info.withValues(alpha: 0.1);
        fg = AppColors.info;
        break;
      case 'Cancelled':
        bg = AppColors.error.withValues(alpha: 0.1);
        fg = AppColors.error;
        break;
      default:
        bg = AppColors.warning.withValues(alpha: 0.1);
        fg = AppColors.warning;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(status, style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12)),
    );
  }

  String _dateStr(DateTime d) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }
}
