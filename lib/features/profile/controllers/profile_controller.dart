import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/address_model.dart';
import '../../../data/mock/mock_data.dart';
import '../../../app/theme/app_theme.dart';
import '../../auth/controllers/auth_controller.dart';

class ProfileController extends GetxController {
  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final Rx<AddressModel?> selectedAddress = Rx<AddressModel?>(null);

  final RxBool notificationsEnabled = true.obs;
  final RxBool darkModeEnabled = false.obs;
  final RxString selectedLanguage = 'English'.obs;
  final RxString selectedCurrency = 'XAF (FCFA)'.obs;

  // ─── Available options ──────────────────────────────
  static const List<String> languages = ['English', 'French', 'Arabic', 'Spanish'];
  static const List<String> currencies = ['XAF (FCFA)', 'USD (\$)', 'EUR (€)', 'GBP (£)', 'NGN (₦)'];

  // ─── SharedPreferences keys ─────────────────────────
  static const _kDarkMode = 'dark_mode';
  static const _kNotifications = 'notifications';
  static const _kLanguage = 'language';
  static const _kCurrency = 'currency';

  @override
  void onInit() {
    super.onInit();
    addresses.assignAll(MockData.addresses);
    selectedAddress.value = addresses.firstWhereOrNull((a) => a.isDefault);
    _loadPreferences();
  }

  // ─── Persistence ────────────────────────────────────

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final dark = prefs.getBool(_kDarkMode) ?? false;
    notificationsEnabled.value = prefs.getBool(_kNotifications) ?? true;
    selectedLanguage.value = prefs.getString(_kLanguage) ?? 'English';
    selectedCurrency.value = prefs.getString(_kCurrency) ?? 'XAF (FCFA)';

    // Apply theme after loading
    darkModeEnabled.value = dark;
    if (dark) {
      Get.changeTheme(AppTheme.darkTheme);
    }
  }

  // ─── Dark Mode ──────────────────────────────────────

  Future<void> toggleDarkMode(bool val) async {
    darkModeEnabled.value = val;
    Get.changeTheme(val ? AppTheme.darkTheme : AppTheme.lightTheme);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkMode, val);
  }

  // ─── Notifications ──────────────────────────────────

  Future<void> toggleNotifications(bool val) async {
    notificationsEnabled.value = val;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kNotifications, val);
  }

  // ─── Language ───────────────────────────────────────

  Future<void> setLanguage(String lang) async {
    selectedLanguage.value = lang;
    
    // Actually update the app locale
    Get.updateLocale(getLocale());
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLanguage, lang);
  }

  Locale getLocale() {
    switch (selectedLanguage.value) {
      case 'French':
        return const Locale('fr', 'FR');
      case 'Arabic':
        return const Locale('ar', 'AE');
      case 'Spanish':
        return const Locale('es', 'ES');
      default:
        return const Locale('en', 'US');
    }
  }

  void showLanguagePicker() {
    _showOptionSheet(
      title: 'Select Language',
      icon: Icons.language_outlined,
      options: languages,
      current: selectedLanguage.value,
      onSelect: (val) => setLanguage(val),
    );
  }

  // ─── Currency ───────────────────────────────────────

  Future<void> setCurrency(String currency) async {
    selectedCurrency.value = currency;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kCurrency, currency);
  }

  void showCurrencyPicker() {
    _showOptionSheet(
      title: 'select_currency'.tr,
      icon: Icons.currency_exchange,
      options: currencies,
      current: selectedCurrency.value,
      onSelect: (val) => setCurrency(val),
    );
  }

  // ─── Formatting Helpers ─────────────────────────────

  String formatPrice(double price) {
    if (selectedCurrency.value.contains('FCFA')) {
      // For mock simplicity, we'll just append FCFA. 
      // If actual conversion is needed: (price * 600).toStringAsFixed(0)
      return '${(price * 600).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")} FCFA';
    }
    
    String symbol = '\$';
    if (selectedCurrency.value.contains('€')) symbol = '€';
    if (selectedCurrency.value.contains('£')) symbol = '£';
    if (selectedCurrency.value.contains('₦')) symbol = '₦';
    
    return '$symbol${price.toStringAsFixed(2)}';
  }

  // ─── Reusable bottom sheet ──────────────────────────

  void _showOptionSheet({
    required String title,
    required IconData icon,
    required List<String> options,
    required String current,
    required void Function(String) onSelect,
  }) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        decoration: BoxDecoration(
          color: Get.theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Row(
              children: [
                Icon(icon, color: const Color(0xFFE07B54), size: 22),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...options.map((opt) {
              final isSelected = opt == current;
              return GestureDetector(
                onTap: () {
                  Get.back();
                  onSelect(opt);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFE07B54).withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFE07B54)
                          : Colors.grey.shade200,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          opt,
                          style: TextStyle(
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 15,
                            color: isSelected
                                ? const Color(0xFFE07B54)
                                : Get.theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(Icons.check_circle_rounded,
                            color: Color(0xFFE07B54), size: 20),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  // ─── Addresses ──────────────────────────────────────

  UserModel? get user => Get.find<AuthController>().currentUser.value;

  void selectAddress(AddressModel address) => selectedAddress.value = address;

  void addAddress(AddressModel address) {
    addresses.add(address);
    if (addresses.length == 1) selectedAddress.value = address;
  }

  void removeAddress(String id) {
    addresses.removeWhere((a) => a.id == id);
    if (selectedAddress.value?.id == id) {
      selectedAddress.value = addresses.isNotEmpty ? addresses[0] : null;
    }
  }
}
