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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((i) => i.toJson()).toList(),
      'shippingAddress': shippingAddress.toJson(),
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'trackingNumber': trackingNumber,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      shippingAddress: AddressModel.fromJson(
          json['shippingAddress'] as Map<String, dynamic>? ?? {}),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['paymentMethod'] ?? 'Cash on Delivery',
      status: json['status'] ?? 'Pending',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
          : DateTime.now(),
      trackingNumber: json['trackingNumber'] as String?,
    );
  }
}

