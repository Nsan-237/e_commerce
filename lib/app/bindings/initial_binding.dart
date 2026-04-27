import 'package:get/get.dart';
import '../../features/cart/controllers/cart_controller.dart';
import '../../features/products/controllers/product_controller.dart';
import '../../features/orders/controllers/order_controller.dart';
import '../../features/profile/controllers/profile_controller.dart';
import '../../features/home/controllers/home_controller.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../../features/main/controllers/main_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // ⚠️ AuthController is already registered in main() before runApp.
    // Do NOT re-register it here.

    // ProductController starts the Firestore stream immediately
    Get.put<ProductController>(ProductController(), permanent: true);

    // HomeController listens to ProductController via ever()
    Get.put<HomeController>(HomeController(), permanent: true);

    // ProfileController and OrderController use AuthController
    // ProfileController may already exist from GetBuilder in MyApp,
    // so use putIfAbsent pattern:
    if (!Get.isRegistered<ProfileController>()) {
      Get.put<ProfileController>(ProfileController(), permanent: true);
    }
    Get.put<OrderController>(OrderController(), permanent: true);

    // No dependencies — can stay lazy
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
    Get.lazyPut<MainController>(() => MainController(), fenix: true);
  }
}


