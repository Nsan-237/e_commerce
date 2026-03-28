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
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<MainController>(() => MainController(), fenix: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<ProductController>(() => ProductController(), fenix: true);
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
    Get.lazyPut<OrderController>(() => OrderController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
  }
}
