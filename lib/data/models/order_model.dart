import 'cart_item_model.dart';
import 'address_model.dart';

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final AddressModel shippingAddress;
  final double totalAmount;
  final String paymentMethod;
  String status;
  final DateTime createdAt;
  final String? trackingNumber;

  OrderModel({
    required this.id,
    required this.items,
    required this.shippingAddress,
    required this.totalAmount,
    this.paymentMethod = 'Cash on Delivery',
    this.status = 'Pending',
    required this.createdAt,
    this.trackingNumber,
  });

  double get subtotal => items.fold(0, (sum, i) => sum + i.totalPrice);
  double get deliveryFee => totalAmount - subtotal;
}
