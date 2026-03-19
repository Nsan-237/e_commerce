import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/address_model.dart';
import '../../profile/controllers/profile_controller.dart';

class AddShippingAddressScreen extends StatefulWidget {
  const AddShippingAddressScreen({super.key});

  @override
  State<AddShippingAddressScreen> createState() => _AddShippingAddressScreenState();
}

class _AddShippingAddressScreenState extends State<AddShippingAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addr1Ctrl = TextEditingController();
  final _addr2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  String _label = 'Home';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addr1Ctrl.dispose();
    _addr2Ctrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _zipCtrl.dispose();
    super.dispose();
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final addr = AddressModel(
        id: const Uuid().v4(),
        label: _label,
        fullName: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        addressLine1: _addr1Ctrl.text.trim(),
        addressLine2: _addr2Ctrl.text.trim(),
        city: _cityCtrl.text.trim(),
        state: _stateCtrl.text.trim(),
        zipCode: _zipCtrl.text.trim(),
      );
      Get.find<ProfileController>().addAddress(addr);
      Get.back();
      Get.snackbar('Address Saved', 'New address added successfully',
          snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Address')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Label chips
              Row(
                children: ['Home', 'Work', 'Other'].map((l) {
                  final selected = _label == l;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l),
                      selected: selected,
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textPrimary),
                      onSelected: (_) => setState(() => _label = l),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              _field(_nameCtrl, 'Full Name', Icons.person_outline),
              _field(_phoneCtrl, 'Phone Number', Icons.phone_outlined, type: TextInputType.phone),
              _field(_addr1Ctrl, 'Address Line 1', Icons.location_on_outlined),
              _field(_addr2Ctrl, 'Address Line 2 (optional)', Icons.location_on_outlined, required: false),
              Row(
                children: [
                  Expanded(child: _field(_cityCtrl, 'City', null)),
                  const SizedBox(width: 12),
                  Expanded(child: _field(_stateCtrl, 'State', null)),
                ],
              ),
              _field(_zipCtrl, 'Zip Code', null, type: TextInputType.number),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _saveAddress, child: const Text('Save Address')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label, IconData? icon,
      {TextInputType type = TextInputType.text, bool required = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon) : null,
        ),
        validator: required ? (v) => v == null || v.isEmpty ? '$label is required' : null : null,
      ),
    );
  }
}
