import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/mock/mock_data.dart';
import '../../products/controllers/product_controller.dart';

class HomeController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> newArrivals = <ProductModel>[].obs;
  final RxList<Map<String, String>> categories = <Map<String, String>>[].obs;
  final RxList<Map<String, String>> banners = <Map<String, String>>[].obs;
  final RxInt currentBannerIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // Load categories and banners from mock (these don't change)
    categories.assignAll(MockData.categories);
    banners.assignAll(MockData.banners);

    // React to the Firestore product stream in ProductController
    final productCtrl = Get.find<ProductController>();
    ever(productCtrl.products, (List<ProductModel> allProducts) {
      products.assignAll(allProducts);
      featuredProducts.assignAll(allProducts.where((p) => p.isFeatured).toList());
      newArrivals.assignAll(allProducts.where((p) => p.isNew).toList());
    });

    // If products are already loaded (e.g. controller was initialized earlier), sync now
    if (productCtrl.products.isNotEmpty) {
      products.assignAll(productCtrl.products);
      featuredProducts.assignAll(productCtrl.products.where((p) => p.isFeatured).toList());
      newArrivals.assignAll(productCtrl.products.where((p) => p.isNew).toList());
    }
  }

  List<ProductModel> getByCategory(String category) {
    if (category == 'All') return products;
    return products.where((p) => p.category == category).toList();
  }
}
