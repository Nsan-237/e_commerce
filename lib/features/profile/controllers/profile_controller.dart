import 'package:get/get.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/address_model.dart';
import '../../../data/mock/mock_data.dart';
import '../../auth/controllers/auth_controller.dart';

class ProfileController extends GetxController {
  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final Rx<AddressModel?> selectedAddress = Rx<AddressModel?>(null);
  final RxBool notificationsEnabled = true.obs;
  final RxBool darkModeEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    addresses.assignAll(MockData.addresses);
    selectedAddress.value = addresses.firstWhereOrNull((a) => a.isDefault);
  }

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

  void toggleNotifications(bool val) => notificationsEnabled.value = val;
  void toggleDarkMode(bool val) => darkModeEnabled.value = val;
}
