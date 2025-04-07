import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../localization/language_constrants.dart';
import '../../utils/custom_text.dart';
import '../component/inputs/ new/ customTextFormField. dart.dart';
import 'country/controller/country_controller.dart';
import 'country/country_picker_dropdown.dart';

class IDPhoneValidationScreen extends StatefulWidget {
  final TextEditingController? controller ;
  const IDPhoneValidationScreen({super.key, this.controller});

  @override
  State<IDPhoneValidationScreen> createState() => _IDPhoneValidationScreenState();
}

class _IDPhoneValidationScreenState extends State<IDPhoneValidationScreen> {
  // التحقق من صحة رقم الهاتف
  String? validatePhone(String? value) {
    final countryController = Provider.of<CountryController>(context, listen:  false) ;
    if (value == null || value.isEmpty) {
      return '${getTranslated('enter_phone_number', context)}';
    }
    final int requiredLength = countryController.countryPhoneLengths[countryController.selectedCode] ?? 10;
    if (value.length != requiredLength) {
      return '${getTranslated('phone_number_must_be_exactly', context)} $requiredLength ${getTranslated('digits', context)}';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return '${getTranslated('phone_number_must_contain_only_numbers', context)}';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only( top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText('${getTranslated('phone_number', context)}'),
          SizedBox(height: 8),
          Row(
            children: [
              const CountryPickerDropdown(),
              SizedBox(width: 10),
              Expanded(
                child: CustomTextFormFiled(
                  hintText: '${getTranslated('enter_phone_number', context)}',
                  validator: validatePhone,
                  controller: widget.controller,
                  textInputType: TextInputType.phone,
                  borderColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
