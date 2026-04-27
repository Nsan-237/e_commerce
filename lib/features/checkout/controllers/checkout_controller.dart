import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/campay_service.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/address_model.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../orders/controllers/order_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';

enum PaymentMethod { cod, orangeMoney, mtnMomo }

class CheckoutController extends GetxController {
  final Rx<PaymentMethod> selectedMethod = PaymentMethod.cod.obs;
  final RxString phoneNumber = ''.obs;
  final RxBool isProcessing = false.obs;
  final RxString paymentStatus = ''.obs;

  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Auto-fill with user's profile phone if available
    final profileCtrl = Get.find<ProfileController>();
    final userPhone = profileCtrl.user?.phone ?? '';
    if (userPhone.isNotEmpty) {
      phoneController.text = userPhone;
      phoneNumber.value = userPhone;
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  void selectPaymentMethod(PaymentMethod method) {
    selectedMethod.value = method;
  }

  /// Formats the phone number to international Cameroon format.
  /// Accepts: 677777777, 6 77 77 77 77, +237677777777, 237677777777
  String _formatPhone(String raw) {
    String digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('237') && digits.length == 12) return digits;
    if (digits.startsWith('6') && digits.length == 9) return '237$digits';
    if (digits.startsWith('0') && digits.length == 10) return '237${digits.substring(1)}';
    return digits; // return as-is and let Campay validate
  }

  bool get _needsPhone =>
      selectedMethod.value == PaymentMethod.orangeMoney ||
      selectedMethod.value == PaymentMethod.mtnMomo;

  String get _paymentMethodLabel {
    switch (selectedMethod.value) {
      case PaymentMethod.cod:
        return 'Cash on Delivery';
      case PaymentMethod.orangeMoney:
        return 'Orange Money';
      case PaymentMethod.mtnMomo:
        return 'MTN Mobile Money';
    }
  }

  /// Main entry point — processes the payment and places the order.
  Future<void> processPayment({
    required List<CartItemModel> items,
    required AddressModel address,
  }) async {
    // ── Validation ──
    if (_needsPhone && phoneController.text.trim().isEmpty) {
      Get.snackbar('Phone Required', 'Please enter your Mobile Money phone number.',
          backgroundColor: AppColors.warning, colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
      return;
    }

    isProcessing.value = true;
    paymentStatus.value = '';

    if (selectedMethod.value == PaymentMethod.cod) {
      // COD — no payment gateway needed, just place the order
      await _placeOrder(items: items, address: address);
    } else {
      // Mobile Money — real Campay API flow
      await _processMobileMoney(items: items, address: address);
    }

    isProcessing.value = false;
  }

  /// Real Mobile Money payment flow via Campay API.
  Future<void> _processMobileMoney({
    required List<CartItemModel> items,
    required AddressModel address,
  }) async {
    final phone = _formatPhone(phoneController.text.trim());
    final cartCtrl = Get.find<CartController>();
    final amount = cartCtrl.total.toInt(); // Campay expects integer XAF

    // ── Step 1: Get auth token ──
    paymentStatus.value = 'Authenticating with payment server...';
    final token = await CampayService.getToken();
    if (token == null) {
      paymentStatus.value = '';
      Get.snackbar('Payment Error', 'Could not connect to payment server. Try again.',
          backgroundColor: AppColors.error, colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
      return;
    }

    // ── Step 2: Request payment (pushes USSD to phone) ──
    paymentStatus.value = 'Sending payment request to your phone...';
    
    // ⚠️ SANDBOX LIMIT: Campay test environment only allows max 25 XAF.
    // For testing, we hardcode the API amount to 10 XAF. 
    // TODO: When going live, change this back to: `amount: amount`
    final testAmount = 10; 
    
    final paymentResult = await CampayService.requestPayment(
      token: token,
      phoneNumber: phone,
      amount: testAmount,
      description: 'Order Payment',
    );

    if (paymentResult == null || paymentResult['reference'] == null) {
      paymentStatus.value = '';
      Get.snackbar('Payment Failed', 'Could not initiate payment. Check your phone number.',
          backgroundColor: AppColors.error, colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
      return;
    }

    final reference = paymentResult['reference'] as String;

    // ── Step 3: Poll for result ──
    paymentStatus.value = '📱 Check your phone and enter your PIN...';

    final finalStatus = await CampayService.pollUntilResolved(
      token: token,
      reference: reference,
    );

    if (finalStatus == 'SUCCESSFUL') {
      paymentStatus.value = '✅ Payment successful!';
      await _placeOrder(items: items, address: address);
    } else if (finalStatus == 'FAILED') {
      paymentStatus.value = '';
      Get.snackbar('Payment Declined', 'The payment was rejected. Please try again.',
          backgroundColor: AppColors.error, colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
    } else {
      paymentStatus.value = '';
      Get.snackbar('Payment Timeout', 'No response received. Please try again.',
          backgroundColor: AppColors.warning, colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
    }
  }

  /// Saves the order to Firestore and navigates to success.
  Future<void> _placeOrder({
    required List<CartItemModel> items,
    required AddressModel address,
  }) async {
    final orderCtrl = Get.find<OrderController>();
    await orderCtrl.placeOrder(
      items: items,
      address: address,
      paymentMethod: _paymentMethodLabel,
    );

    Get.offAllNamed(AppRoutes.main);
    Get.snackbar(
      'Order Placed! 🎉',
      'Your order has been placed via $_paymentMethodLabel',
      backgroundColor: AppColors.success,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
    );
  }
}
