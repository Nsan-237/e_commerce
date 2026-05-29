import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../controllers/auth_controller.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _phoneCtrl = TextEditingController();
  final AuthController _auth = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();

  String _selectedCountryCode = '+1';
  final List<Map<String, String>> _countries = [
    {'code': '+93', 'flag': '🇦🇫', 'name': 'Afghanistan'},
    {'code': '+355', 'flag': '🇦🇱', 'name': 'Albania'},
    {'code': '+213', 'flag': '🇩🇿', 'name': 'Algeria'},
    {'code': '+1-268', 'flag': '🇦🇬', 'name': 'Antigua and Barbuda'},
    {'code': '+376', 'flag': '🇦🇩', 'name': 'Andorra'},
    {'code': '+244', 'flag': '🇦🇴', 'name': 'Angola'},
    {'code': '+54', 'flag': '🇦🇷', 'name': 'Argentina'},
    {'code': '+374', 'flag': '🇦🇲', 'name': 'Armenia'},
    {'code': '+61', 'flag': '🇦🇺', 'name': 'Australia'},
    {'code': '+43', 'flag': '🇦🇹', 'name': 'Austria'},
    {'code': '+994', 'flag': '🇦🇿', 'name': 'Azerbaijan'},
    {'code': '+1-242', 'flag': '🇧🇸', 'name': 'Bahamas'},
    {'code': '+973', 'flag': '🇧🇭', 'name': 'Bahrain'},
    {'code': '+880', 'flag': '🇧🇩', 'name': 'Bangladesh'},
    {'code': '+1-246', 'flag': '🇧🇧', 'name': 'Barbados'},
    {'code': '+375', 'flag': '🇧🇾', 'name': 'Belarus'},
    {'code': '+32', 'flag': '🇧🇪', 'name': 'Belgium'},
    {'code': '+501', 'flag': '🇧🇿', 'name': 'Belize'},
    {'code': '+229', 'flag': '🇧🇯', 'name': 'Benin'},
    {'code': '+1-441', 'flag': '🇧🇲', 'name': 'Bermuda'},
    {'code': '+975', 'flag': '🇧🇹', 'name': 'Bhutan'},
    {'code': '+591', 'flag': '🇧🇴', 'name': 'Bolivia'},
    {'code': '+387', 'flag': '🇧🇦', 'name': 'Bosnia and Herzegovina'},
    {'code': '+267', 'flag': '🇧🇼', 'name': 'Botswana'},
    {'code': '+55', 'flag': '🇧🇷', 'name': 'Brazil'},
    {'code': '+1-284', 'flag': '🇻🇬', 'name': 'British Virgin Islands'},
    {'code': '+673', 'flag': '🇧🇳', 'name': 'Brunei'},
    {'code': '+359', 'flag': '🇧🇬', 'name': 'Bulgaria'},
    {'code': '+226', 'flag': '🇧🇫', 'name': 'Burkina Faso'},
    {'code': '+257', 'flag': '🇧🇮', 'name': 'Burundi'},
    // ... (add more countries as needed up to Z)
    {'code': '+237', 'flag': '🇨🇲', 'name': 'Cameroon'},
    {'code': '+234', 'flag': '🇳🇬', 'name': 'Nigeria'},
    {'code': '+243', 'flag': '🇨🇩', 'name': 'Congo'},
    {'code': '+1', 'flag': '🇺🇸', 'name': 'USA'},
    {'code': '+33', 'flag': '🇫🇷', 'name': 'France'},
  ];

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
          title: const Text('Phone Verification'),
          leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded), onPressed: Get.back)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),
            Center(child: const Text('📱', style: TextStyle(fontSize: 80))),
            const SizedBox(height: 24),
            const Text('Enter Phone Number',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            const Text('We\'ll send a verification code to this number',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Container(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedCountryCode,
                            icon: const Icon(Icons.arrow_drop_down, size: 20, color: AppColors.textSecondary),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _selectedCountryCode = newValue;
                                });
                              }
                            },
                            items: _countries.map<DropdownMenuItem<String>>((Map<String, String> country) {
                              return DropdownMenuItem<String>(
                                value: country['code'],
                                child: Text(
                                  '${country['flag']} ${country['code']}',
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        Container(
                          height: 20,
                          width: 1,
                          color: Colors.grey.shade300,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                      ],
                    ),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Phone number is required';
                  if (v.startsWith('+')) return 'Enter number without country code';
                  return null;
                },
              ),
            ),
            const SizedBox(height: 32),
            Obx(() => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _auth.isLoading.value
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              final fullNumber = '$_selectedCountryCode${_phoneCtrl.text.trim()}';
                              _auth.sendPhoneOtp(fullNumber);
                            }
                          },
                    child: _auth.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text('Send Code'),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
