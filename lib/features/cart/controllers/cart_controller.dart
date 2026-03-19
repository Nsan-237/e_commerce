import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/product_model.dart';

class CartController extends GetxController {
  final RxList<CartItemModel> items = <CartItemModel>[].obs;

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
  double get subtotal => items.fold(0.0, (sum, i) => sum + i.totalPrice);
  double get deliveryFee => subtotal > 100 ? 0 : 5.99;
  double get total => subtotal + deliveryFee;

  void addToCart(ProductModel product, {String size = '', String color = '', int qty = 1}) {
    final index = items.indexWhere(
      (i) => i.product.id == product.id && i.selectedSize == size && i.selectedColor == color,
    );
    if (index != -1) {
      items[index] = items[index].copyWith(quantity: items[index].quantity + qty);
    } else {
      items.add(CartItemModel(
        product: product,
        quantity: qty,
        selectedSize: size,
        selectedColor: color,
      ));
    }
    Get.snackbar(
      'Added to Cart',
      '${product.name} added successfully',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  void removeFromCart(int index) => items.removeAt(index);

  void increaseQty(int index) {
    items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
  }

  void decreaseQty(int index) {
    if (items[index].quantity > 1) {
      items[index] = items[index].copyWith(quantity: items[index].quantity - 1);
    } else {
      removeFromCart(index);
    }
  }

  void clearCart() => items.clear();

  bool isInCart(String productId) => items.any((i) => i.product.id == productId);
}
