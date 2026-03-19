import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/user_model.dart';
import '../../../app/routes/app_routes.dart';

class AuthController extends GetxController {
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(AppConstants.keyLoggedIn) ?? false;
    if (loggedIn) {
      currentUser.value = UserModel(
        id: prefs.getString(AppConstants.keyUserId) ?? 'u1',
        name: prefs.getString(AppConstants.keyUserName) ?? 'John Doe',
        email: prefs.getString(AppConstants.keyUserEmail) ?? 'john@example.com',
        phone: prefs.getString(AppConstants.keyUserPhone) ?? '',
        avatar: prefs.getString(AppConstants.keyUserAvatar) ?? '',
      );
      isLoggedIn.value = true;
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); // Simulate network call

    // Mock login — success always for now
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyLoggedIn, true);
    await prefs.setString(AppConstants.keyUserId, 'u1');
    await prefs.setString(AppConstants.keyUserName, 'John Doe');
    await prefs.setString(AppConstants.keyUserEmail, email);

    currentUser.value = UserModel(id: 'u1', name: 'John Doe', email: email);
    isLoggedIn.value = true;
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.loginSuccess);
  }

  Future<void> register(String name, String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyLoggedIn, true);
    await prefs.setString(AppConstants.keyUserId, 'u1');
    await prefs.setString(AppConstants.keyUserName, name);
    await prefs.setString(AppConstants.keyUserEmail, email);

    currentUser.value = UserModel(id: 'u1', name: name, email: email);
    isLoggedIn.value = true;
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.completeProfile);
  }

  Future<void> sendPasswordReset(String email) async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isLoading.value = false;
    Get.snackbar('Email Sent', 'Check your inbox for password reset instructions');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    currentUser.value = null;
    isLoggedIn.value = false;
    Get.offAllNamed(AppRoutes.login);
  }
}
