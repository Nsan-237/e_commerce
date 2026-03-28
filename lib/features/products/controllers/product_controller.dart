import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/review_model.dart';
import '../../../data/mock/mock_data.dart';


class ProductController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final Rx<ProductModel?> selectedProduct = Rx<ProductModel?>(null);
  final RxList<ReviewModel> productReviews = <ReviewModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedSize = ''.obs;
  final RxString selectedColor = ''.obs;
  final RxList<String> wishlist = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    products.assignAll(MockData.products);
  }

  void selectProduct(ProductModel product) {
    selectedProduct.value = product;
    selectedSize.value = product.sizes.isNotEmpty ? product.sizes[0] : '';
    selectedColor.value = product.colors.isNotEmpty ? product.colors[0] : '';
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
