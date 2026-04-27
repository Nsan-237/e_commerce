import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/review_model.dart';
import '../../../data/mock/mock_data.dart';

class ProductController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final Rx<ProductModel?> selectedProduct = Rx<ProductModel?>(null);
  final RxList<ReviewModel> productReviews = <ReviewModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedSize = ''.obs;
  final RxString selectedColor = ''.obs;
  final RxList<String> wishlist = <String>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _listenToProducts();
  }

  /// Opens a real-time stream from Firestore 'products' collection.
  /// The UI reacts automatically whenever Firestore data changes.
  void _listenToProducts() {
    isLoading.value = true;
    _firestore
        .collection('products')
        .snapshots()
        .listen(
      (snapshot) {
        products.assignAll(
          snapshot.docs
              .map((doc) => ProductModel.fromJson(doc.data()))
              .toList(),
        );
        isLoading.value = false;
        debugPrint('📦 [ProductController] Loaded ${products.length} products from Firestore.');
      },
      onError: (e) {
        isLoading.value = false;
        debugPrint('❌ [ProductController] Firestore error: $e');
        Get.snackbar('Error', 'Failed to load products. Please check your connection.');
      },
    );
  }

  void selectProduct(ProductModel product) {
    selectedProduct.value = product;
    selectedSize.value = product.sizes.isNotEmpty ? product.sizes[0] : '';
    selectedColor.value = product.colors.isNotEmpty ? product.colors[0] : '';
    // Reviews still served from mock for now — Firestore reviews are a later phase
    productReviews.assignAll(
      MockData.reviews.where((r) => r.productId == product.id).toList(),
    );
  }

  void selectSize(String size) => selectedSize.value = size;
  void selectColor(String color) => selectedColor.value = color;

  void toggleWishlist(String productId) {
    if (wishlist.contains(productId)) {
      wishlist.remove(productId);
    } else {
      wishlist.add(productId);
    }
  }

  bool isWishlisted(String productId) => wishlist.contains(productId);

  List<ProductModel> getByCategory(String cat) {
    selectedCategory.value = cat;
    if (cat == 'All') return products;
    return products.where((p) => p.category == cat).toList();
  }

  List<ProductModel> search(String query) {
    return products
        .where((p) =>
            p.name.toLowerCase().contains(query.toLowerCase()) ||
            p.category.toLowerCase().contains(query.toLowerCase()) ||
            p.brand.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  void addReview(ReviewModel review) {
    productReviews.insert(0, review);
  }
}
