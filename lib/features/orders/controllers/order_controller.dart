import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/address_model.dart';
import '../../../data/models/review_model.dart';
import '../../../data/mock/mock_data.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../core/services/notification_service.dart';

class OrderController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final Rx<OrderModel?> selectedOrder = Rx<OrderModel?>(null);
  final RxBool isPlacingOrder = false.obs;
  final RxBool isLoading = true.obs;
  final _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    // React to auth changes — load orders when user logs in
    final authCtrl = Get.find<AuthController>();
    ever(authCtrl.currentUser, (_) => _listenToOrders());

    // If a user is already logged in on startup, load immediately
    if (authCtrl.currentUser.value != null) {
      _listenToOrders();
    }
  }

  /// Opens a real-time stream of orders for the current user.
  void _listenToOrders() {
    final uid = Get.find<AuthController>().currentUser.value?.id;
    if (uid == null || uid.isEmpty) {
      orders.clear();
      isLoading.value = false;
      return;
    }

    isLoading.value = true;
    _firestore
        .collection('users')
        .doc(uid)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen(
      (snapshot) {
        orders.assignAll(
          snapshot.docs
              .map((doc) => OrderModel.fromJson(doc.data()))
              .toList(),
        );
        isLoading.value = false;
        debugPrint('📋 [OrderController] Loaded ${orders.length} orders for user $uid.');
      },
      onError: (e) {
        isLoading.value = false;
        debugPrint('❌ [OrderController] Firestore error: $e');
      },
    );
  }

  Future<void> placeOrder({
    required List<CartItemModel> items,
    required AddressModel address,
    String paymentMethod = 'Cash on Delivery',
  }) async {
    final uid = Get.find<AuthController>().currentUser.value?.id;
    if (uid == null || uid.isEmpty) {
      Get.snackbar('Error', 'You must be logged in to place an order.');
      return;
    }

    isPlacingOrder.value = true;

    final cartCtrl = Get.find<CartController>();
    final orderId = 'ORD-${_uuid.v4().substring(0, 6).toUpperCase()}';
    final order = OrderModel(
      id: orderId,
      items: List.from(items),
      shippingAddress: address,
      totalAmount: cartCtrl.total,
      paymentMethod: paymentMethod,
      createdAt: DateTime.now(),
    );

    try {
      // Save to Firestore under users/{uid}/orders/{orderId}
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('orders')
          .doc(orderId)
          .set(order.toJson());

      cartCtrl.clearCart();
      selectedOrder.value = order;

      // Trigger local push notification
      NotificationService.showNotification(
        id: order.hashCode,
        title: 'Order Placed Successfully! 🎉',
        body: 'Your order ${order.id} has been received and is being processed.',
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to place order. Please try again.');
      debugPrint('❌ [OrderController] placeOrder error: $e');
    } finally {
      isPlacingOrder.value = false;
    }
  }

  void selectOrder(OrderModel order) => selectedOrder.value = order;

  bool canReview(OrderModel order) =>
      order.status == 'Delivered' &&
      !MockData.reviews.any(
        (r) => order.items.any((i) => i.product.id == r.productId),
      );

  void addReview(ReviewModel review) {
    MockData.reviews.add(review);
  }
}
