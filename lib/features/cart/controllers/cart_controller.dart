import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/product_model.dart';
import '../../../core/constants/app_constants.dart';

class CartController extends GetxController {
  final RxList<CartItemModel> items = <CartItemModel>[].obs;

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
  double get subtotal => items.fold(0.0, (sum, i) => sum + i.totalPrice);
  double get deliveryFee => subtotal > 100 ? 0 : 5.99;
  double get total => subtotal + deliveryFee;

  @override
  void onInit() {
    super.onInit();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('saved_cart_items');
    if (cartString != null && cartString.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(cartString);
        items.assignAll(decoded.map((e) => CartItemModel.fromJson(e)).toList());
      } catch (e) {
        debugPrint('Error loading cart: $e');
      }
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString('saved_cart_items', encoded);
  }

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
    _saveCart();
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

  void removeFromCart(int index) {
    items.removeAt(index);
    _saveCart();
  }

  void increaseQty(int index) {
    items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
    _saveCart();
  }

  void decreaseQty(int index) {
    if (items[index].quantity > 1) {
      items[index] = items[index].copyWith(quantity: items[index].quantity - 1);
      _saveCart();
    } else {
      removeFromCart(index);
    }
  }

  void clearCart() {
    items.clear();
    _saveCart();
  }

  bool isInCart(String productId) => items.any((i) => i.product.id == productId);
}
