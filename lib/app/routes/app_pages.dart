import 'package:get/get.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/auth/screens/otp_verification_screen.dart';
import '../../features/auth/screens/login_success_screen.dart';
import '../../features/auth/screens/complete_profile_screen.dart';
import '../../features/main/screens/main_screen.dart';
import '../../features/products/screens/product_detail_screen.dart';
import '../../features/products/screens/product_description_screen.dart';
import '../../features/products/screens/show_more_screen.dart';
import '../../features/products/screens/filtered_show_more_screen.dart';
import '../../features/cart/screens/cart_screen.dart';
import '../../features/shipping/screens/shipping_addresses_screen.dart';
import '../../features/shipping/screens/add_shipping_address_screen.dart';
import '../../features/checkout/screens/checkout_screen.dart';
import '../../features/checkout/screens/order_success_screen.dart';
import '../../features/orders/screens/orders_screen.dart';
import '../../features/orders/screens/order_detail_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/reviews/screens/add_review_screen.dart';
import '../../features/support/screens/support_chat_screen.dart';
import '../../features/search/screens/search_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),
    GetPage(name: AppRoutes.forgotPassword, page: () => const ForgotPasswordScreen()),
    GetPage(name: AppRoutes.otpScreen, page: () => const OtpScreen()),
    GetPage(name: AppRoutes.otpVerification, page: () => const OtpVerificationScreen()),
    GetPage(name: AppRoutes.loginSuccess, page: () => const LoginSuccessScreen()),
    GetPage(name: AppRoutes.completeProfile, page: () => const CompleteProfileScreen()),
    GetPage(name: AppRoutes.main, page: () => const MainScreen()),
    GetPage(name: AppRoutes.productDetail, page: () => const ProductDetailScreen()),
    GetPage(name: AppRoutes.productDescription, page: () => const ProductDescriptionScreen()),
    GetPage(name: AppRoutes.showMore, page: () => const ShowMoreScreen()),
    GetPage(name: AppRoutes.filteredShowMore, page: () => const FilteredShowMoreScreen()),
    GetPage(name: AppRoutes.cart, page: () => const CartScreen()),
    GetPage(name: AppRoutes.shippingAddresses, page: () => const ShippingAddressesScreen()),
    GetPage(name: AppRoutes.addShippingAddress, page: () => const AddShippingAddressScreen()),
    GetPage(name: AppRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: AppRoutes.orderSuccess, page: () => const OrderSuccessScreen()),
    GetPage(name: AppRoutes.orders, page: () => const OrdersScreen()),
    GetPage(name: AppRoutes.orderDetail, page: () => const OrderDetailScreen()),
    GetPage(name: AppRoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: AppRoutes.editProfile, page: () => const EditProfileScreen()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
    GetPage(name: AppRoutes.notifications, page: () => const NotificationsScreen()),
    GetPage(name: AppRoutes.addReview, page: () => const AddReviewScreen()),
    GetPage(name: AppRoutes.supportChat, page: () => const SupportChatScreen()),
    GetPage(name: AppRoutes.search, page: () => const SearchScreen()),
  ];
}
