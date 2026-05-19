import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../controllers/checkout_controller.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutCtrl = Get.put(CheckoutController());
    final cartCtrl = Get.find<CartController>();
    final profileCtrl = Get.find<ProfileController>();
    final address = profileCtrl.selectedAddress.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: Get.back,
        ),
      ),
      body: Obx(() {
        // ── Processing Overlay ──
        if (checkoutCtrl.isProcessing.value) {
          return Center(
            child: Container(
              margin: const EdgeInsets.all(40),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    width: 64,
                    height: 64,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    checkoutCtrl.paymentStatus.value.isNotEmpty
                        ? checkoutCtrl.paymentStatus.value
                        : 'Processing payment...',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (checkoutCtrl.selectedMethod.value != PaymentMethod.cod) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Do not close this screen',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }

        // ── Main Checkout Layout ──
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Shipping Address Card ──
                    _sectionTitle('📍 Shipping Address'),
                    const SizedBox(height: 8),
                    if (address != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(address.label,
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                            const SizedBox(height: 4),
                            Text(address.fullName, style: const TextStyle(fontSize: 14)),
                            Text(address.fullAddress,
                                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                            Text(address.phone,
                                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          ],
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.shippingAddresses),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.4),
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.add_location_alt_outlined,
                                    color: AppColors.primary, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add a Shipping Address',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: AppColors.primary),
                                    ),
                                    const SizedBox(height: 3),
                                    const Text(
                                      'Tap to add where you\'d like your order delivered',
                                      style: TextStyle(
                                          color: AppColors.textSecondary, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded,
                                  color: AppColors.primary),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 24),

                    // ── Order Summary ──
                    _sectionTitle('🛒 Order Summary'),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          ...cartCtrl.items.map((item) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${item.product.name}  x${item.quantity}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                    Text(
                                      profileCtrl.formatPrice(item.totalPrice),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ],
                                ),
                              )),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total',
                                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                              Text(
                                profileCtrl.formatPrice(cartCtrl.total),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18,
                                    color: AppColors.primary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── Payment Method Selection ──
                    _sectionTitle('💳 Payment Method'),
                    const SizedBox(height: 8),

                    _paymentMethodTile(
                      controller: checkoutCtrl,
                      method: PaymentMethod.cod,
                      icon: Icons.local_shipping_outlined,
                      label: 'Cash on Delivery',
                      subtitle: 'Pay when you receive your order',
                      color: AppColors.success,
                    ),
                    const SizedBox(height: 10),
                    _paymentMethodTile(
                      controller: checkoutCtrl,
                      method: PaymentMethod.orangeMoney,
                      icon: Icons.phone_android,
                      label: 'Orange Money',
                      subtitle: 'Pay via OM USSD prompt',
                      color: const Color(0xFFFF6600), // Orange brand color
                    ),
                    const SizedBox(height: 10),
                    _paymentMethodTile(
                      controller: checkoutCtrl,
                      method: PaymentMethod.mtnMomo,
                      icon: Icons.phone_android,
                      label: 'MTN Mobile Money',
                      subtitle: 'Pay via MoMo USSD prompt',
                      color: const Color(0xFFFFCC00), // MTN brand color
                    ),

                    // ── Phone Number Input (conditionally shown) ──
                    if (checkoutCtrl.selectedMethod.value == PaymentMethod.orangeMoney ||
                        checkoutCtrl.selectedMethod.value == PaymentMethod.mtnMomo) ...[
                      const SizedBox(height: 20),
                      _sectionTitle('📱 Mobile Money Number'),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: TextField(
                          controller: checkoutCtrl.phoneController,
                          keyboardType: TextInputType.phone,
                          onChanged: (v) => checkoutCtrl.phoneNumber.value = v,
                          decoration: InputDecoration(
                            hintText: checkoutCtrl.selectedMethod.value == PaymentMethod.orangeMoney
                                ? 'e.g. 699 123 456'
                                : 'e.g. 677 123 456',
                            prefixIcon: const Padding(
                              padding: EdgeInsets.only(left: 16, top: 13, bottom: 13),
                              child: Text('+237 ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                      color: AppColors.textPrimary)),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                          style: const TextStyle(fontSize: 16, letterSpacing: 1),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'A USSD prompt will be sent to this number. Enter your PIN on your phone to confirm.',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                      ),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ── Bottom Confirm Button ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (address == null) {
                      Get.snackbar('No Address', 'Please select a shipping address first.',
                          snackPosition: SnackPosition.BOTTOM,
                          margin: const EdgeInsets.all(12));
                      return;
                    }
                    checkoutCtrl.processPayment(
                      items: cartCtrl.items.toList(),
                      address: address,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    checkoutCtrl.selectedMethod.value == PaymentMethod.cod
                        ? 'Confirm Order (COD)'
                        : 'Pay ${profileCtrl.formatPrice(cartCtrl.total)}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary));
  }

  Widget _paymentMethodTile({
    required CheckoutController controller,
    required PaymentMethod method,
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
  }) {
    return Obx(() {
      final isSelected = controller.selectedMethod.value == method;
      return GestureDetector(
        onTap: () => controller.selectPaymentMethod(method),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.08) : AppColors.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? color : AppColors.border,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected ? color.withValues(alpha: 0.15) : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: isSelected ? color : AppColors.textSecondary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: isSelected ? color : AppColors.textPrimary,
                        )),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Radio<PaymentMethod>(
                value: method,
                groupValue: controller.selectedMethod.value,
                onChanged: (_) => controller.selectPaymentMethod(method),
                activeColor: color,
              ),
            ],
          ),
        ),
      );
    });
  }
}
