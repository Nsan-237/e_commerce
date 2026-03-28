import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  int quantity;
  String selectedSize;
  String selectedColor;

  CartItemModel({
    required this.product,
    this.quantity = 1,
    this.selectedSize = '',
    this.selectedColor = '',
  });

  double get totalPrice => product.price * quantity;

  CartItemModel copyWith({int? quantity, String? selectedSize, String? selectedColor}) {
    return CartItemModel(
      product: product,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'selectedSize': selectedSize,
      'selectedColor': selectedColor,
    };
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      selectedSize: json['selectedSize'] ?? '',
      selectedColor: json['selectedColor'] ?? '',
    );
  }
}
