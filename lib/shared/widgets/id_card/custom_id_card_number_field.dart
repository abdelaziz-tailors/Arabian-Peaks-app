
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/custom_text.dart';
import '../../component/inputs/ new/ customTextFormField. dart.dart';
import '../country/controller/country_controller.dart';

class CustomIdCardNumberField extends StatefulWidget {
  const CustomIdCardNumberField({super.key, this.controller});
  final TextEditingController? controller ;
  @override
  State<CustomIdCardNumberField> createState() => _CustomIdCardNumberFieldState();
}

class _CustomIdCardNumberFieldState extends State<CustomIdCardNumberField> {

  // قائمة الدول مع أكواد الاتصال والأعلام
  final List<Map<String, String>> countries = [
    {"code": "+02", "name": "Egypt (EGY)", "flag": "🇪🇬"},
    {"code": "+966", "name": "Saudi Arabia (KSA)", "flag": "🇸🇦"},
    {"code": "+971", "name": "United Arab Emirates (UAE)", "flag": "🇦🇪"},
    {"code": "+974", "name": "Qatar (QA)", "flag": "🇶🇦"},
    {"code": "+965", "name": "Kuwait (KW)", "flag": "🇰🇼"},
    {"code": "+1", "name": "United States (USA)", "flag": "🇺🇸"},
    {"code": "+44", "name": "United Kingdom (UK)", "flag": "🇬🇧"},
    {"code": "+91", "name": "India (IN)", "flag": "🇮🇳"},
    {"code": "+33", "name": "France (FR)", "flag": "🇫🇷"},
    {"code": "+49", "name": "Germany (DE)", "flag": "🇩🇪"},
    {"code": "+61", "name": "Australia (AU)", "flag": "🇦🇺"},
  ];

  // أطوال أرقام الهوية حسب الدولة

  // التحقق من صحة رقم الهوية
  String? validateID(String? value) {
    final countryController = Provider.of<CountryController>(context, listen:  false) ;

    if (value == null || value.isEmpty) {
      return 'Please enter your ID number';
    }
    final int requiredLength = countryController.countryIDLengths[countryController.selectedCode] ?? 14;
    if (value.length != requiredLength) {
      return 'ID number must be exactly $requiredLength digits';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'ID number must contain only numbers';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText('ID Number'),
          SizedBox(height: 8),
          CustomTextFormFiled(
            borderColor: Colors.white,
            textInputType: TextInputType.number,
            validator: validateID,
            hintText: "Enter the passenger's ID number",
            controller: widget.controller,
          ),
        ],
      ),
    );
  }
}
