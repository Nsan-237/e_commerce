import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../orders/controllers/order_controller.dart';

class ShippingAddressesScreen extends StatelessWidget {
  const ShippingAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileCtrl = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shipping Address'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded), onPressed: Get.back),
      ),
      body: Obx(() => Column(
            children: [
              Expanded(
                child: profileCtrl.addresses.isEmpty
                    ? const Center(child: Text('No saved addresses', style: TextStyle(color: AppColors.textSecondary)))
                    : ListView.separated(
                        padding: const EdgeInsets.all(20),
                        itemCount: profileCtrl.addresses.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final addr = profileCtrl.addresses[i];
                          final isSelected = profileCtrl.selectedAddress.value?.id == addr.id;
                          return GestureDetector(
                            onTap: () => profileCtrl.selectAddress(addr),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.primaryLight : AppColors.cardBg,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected ? AppColors.primary : AppColors.border,
                                  width: isSelected ? 1.5 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppColors.primary : AppColors.cardBg,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      addr.label == 'Home' ? Icons.home_outlined : Icons.work_outline,
                                      color: isSelected ? Colors.white : AppColors.textSecondary,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(addr.label,
                                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                                        const SizedBox(height: 4),
                                        Text(addr.fullAddress,
                                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                      ],
                                    ),
                                  ),
                                  // ignore: deprecated_member_use
                                  Radio<String>(
                                    value: addr.id,
                                    // ignore: deprecated_member_use
                                    groupValue: profileCtrl.selectedAddress.value?.id,
                                    // ignore: deprecated_member_use
                                    onChanged: (_) => profileCtrl.selectAddress(addr),
                                    activeColor: AppColors.primary,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: OutlinedButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.addShippingAddress),
                  icon: const Icon(Icons.add),
                  label: const Text('Add New Address'),
                  style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: profileCtrl.selectedAddress.value != null
                        ? () {
                            final cartCtrl = Get.find<CartController>();
                            final orderCtrl = Get.find<OrderController>();
                            orderCtrl.placeOrder(
                              items: cartCtrl.items.toList(),
                              address: profileCtrl.selectedAddress.value!,
                            );
                            Get.offAllNamed(AppRoutes.main);
                            Get.snackbar('Order Placed! 🎉', 'Your order has been placed successfully',
                                backgroundColor: AppColors.success, colorText: Colors.white,
                                snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
                          }
                        : null,
                    child: const Text('Confirm Order (COD)'),
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
