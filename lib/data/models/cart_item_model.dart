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
}
