import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../data/mock/mock_data.dart';

class HomeController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> newArrivals = <ProductModel>[].obs;
  final RxList<Map<String, String>> categories = <Map<String, String>>[].obs;
  final RxList<Map<String, String>> banners = <Map<String, String>>[].obs;
  final RxInt currentBannerIndex = 0.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    isLoading.value = true;
    products.assignAll(MockData.products);
    featuredProducts.assignAll(MockData.products.where((p) => p.isFeatured).toList());
    newArrivals.assignAll(MockData.products.where((p) => p.isNew).toList());
    categories.assignAll(MockData.categories);
    banners.assignAll(MockData.banners);
    isLoading.value = false;
  }

  List<ProductModel> getByCategory(String category) {
    if (category == 'All') return products;
    return products.where((p) => p.category == category).toList();
  }
}
