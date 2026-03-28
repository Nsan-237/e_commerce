import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/address_model.dart';
import '../../../data/models/review_model.dart';
import '../../../data/mock/mock_data.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../core/services/notification_service.dart';

class OrderController extends GetxController {
  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final Rx<OrderModel?> selectedOrder = Rx<OrderModel?>(null);
  final RxBool isPlacingOrder = false.obs;
  final _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    _loadMockOrders();
  }

  void _loadMockOrders() {
    // Seed some demo orders
    orders.add(OrderModel(
      id: 'ORD-001',
      items: [
        CartItemModel(
          product: MockData.products[0],
          quantity: 2,
          selectedSize: 'M',
          selectedColor: '#FFFFFF',
        ),
      ],
      shippingAddress: MockData.addresses[0],
      totalAmount: 105.97,
      status: 'Delivered',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ));
    orders.add(OrderModel(
      id: 'ORD-002',
      items: [
        CartItemModel(
          product: MockData.products[8],
          quantity: 1,
          selectedSize: '10',
          selectedColor: '#FFFFFF',
        ),
      ],
      shippingAddress: MockData.addresses[0],
      totalAmount: 115.98,
      status: 'Shipped',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ));
  }

  Future<void> placeOrder({
    required List<CartItemModel> items,
    required AddressModel address,
  }) async {
    isPlacingOrder.value = true;
    await Future.delayed(const Duration(seconds: 2)); // simulate

    final cartCtrl = Get.find<CartController>();
    final order = OrderModel(
      id: 'ORD-${_uuid.v4().substring(0, 6).toUpperCase()}',
      items: List.from(items),
      shippingAddress: address,
      totalAmount: cartCtrl.total,
      createdAt: DateTime.now(),
    );
    orders.insert(0, order);
    cartCtrl.clearCart();
    isPlacingOrder.value = false;
    selectedOrder.value = order;

    // Trigger local push notification
    NotificationService.showNotification(
      id: order.hashCode,
      title: 'Order Placed Successfuly! 🎉',
      body: 'Your order ${order.id} has been received and is being processed.',
    );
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
