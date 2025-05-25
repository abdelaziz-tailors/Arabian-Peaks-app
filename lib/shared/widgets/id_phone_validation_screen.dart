import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../localization/language_constrants.dart';
import '../../utils/custom_text.dart';
import '../component/inputs/ new/ customTextFormField. dart.dart';
import 'country/country_picker_dropdown.dart';

class CountryCodeFormatter extends TextInputFormatter {
  final String countryCode;

  CountryCodeFormatter(this.countryCode);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String cleanedText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
    String codeDigits = countryCode.replaceAll('+', '');

    if (cleanedText.startsWith(codeDigits)) {
      cleanedText = cleanedText.substring(codeDigits.length);
    }

    return TextEditingValue(
      text: cleanedText,
      selection: TextSelection.collapsed(offset: cleanedText.length),
    );
  }
}

class IDPhoneValidationScreen extends StatefulWidget {
  final TextEditingController? controller;

  const IDPhoneValidationScreen({super.key, this.controller});

  @override
  State<IDPhoneValidationScreen> createState() => _IDPhoneValidationScreenState();
}

class _IDPhoneValidationScreenState extends State<IDPhoneValidationScreen> {
  bool _handledInitialPhone = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final controller = Provider.of<AuthController>(context, listen: false);
      String? phoneNumber = widget.controller?.text ?? controller.signupPhoneController.text;

      if (!_handledInitialPhone && phoneNumber.isNotEmpty) {
        _handledInitialPhone = true;

        if (controller.countries.isEmpty) {
          await controller.getCountry(context);
        }

        controller.setCountryByPhoneNumber(phoneNumber);
        _updatePhoneNumber(controller, phoneNumber);
      } else {
        if (controller.countries.isEmpty) {
          await controller.getCountry(context);
        }

        // fallback لدولة افتراضية
        if (controller.selectedCode.isEmpty && controller.countries.isNotEmpty) {
          controller.selectedCode = "+966";
          controller.selectedCountry = controller.countries.firstWhere(
                (c) => c["code"] == "+966",
            orElse: () => controller.countries.first,
          )["name"]!;
        }
      }
    });
  }

  void _updatePhoneNumber(AuthController controller, String phoneNumber) {
    String cleanedPhone = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    String codeDigits = controller.selectedCode.replaceAll('+', '');

    if (cleanedPhone.startsWith(codeDigits)) {
      String updatedPhone = cleanedPhone.substring(codeDigits.length);
      if (widget.controller != null) {
        widget.controller!.text = updatedPhone;
      } else {
        controller.signupPhoneController.text = updatedPhone;
      }
    }
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return '${getTranslated('enter_phone_number', context)}';
    }

    final controller = Provider.of<AuthController>(context, listen: false);
    String selectedCode = controller.selectedCode;
    int requiredLength = controller.countryPhoneLengths[selectedCode] ?? 10;

    String cleanedValue = value.replaceAll(RegExp(r'[^\d]'), '');
    String codeDigits = selectedCode.replaceAll('+', '');

    if (cleanedValue.startsWith(codeDigits)) {
      cleanedValue = cleanedValue.substring(codeDigits.length);
    }

    if ((cleanedValue.length == requiredLength && RegExp(r'^[1-9]\d*$').hasMatch(cleanedValue)) ||
        (cleanedValue.length == requiredLength + 1 &&
            cleanedValue.startsWith('0') &&
            RegExp(r'^0[1-9]\d*$').hasMatch(cleanedValue))) {
      return null;
    } else {
      return '${getTranslated('phone_number_must_be_exactly', context)} $requiredLength ${getTranslated('digits', context)} ${getTranslated('or_with_zero', context)} ${requiredLength + 1} ${getTranslated('digits', context)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText('${getTranslated('phone_number', context)}'),
          const SizedBox(height: 8),
          Consumer<AuthController>(
            builder: (context, controller, child) {
              return Row(
                children: [
                   CountryPickerDropdown(
                     phoneNumber: widget.controller,
                   ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormFiled(
                      key: ValueKey(controller.selectedCode),
                      hintText:
                      '${getTranslated('enter_phone_number', context)} (e.g., ${controller.selectedCode == "+20" ? "1012345678 or 01012345678" : "123456789"})',
                      validator: validatePhone,
                      controller: widget.controller ?? controller.signupPhoneController,
                      textInputType: TextInputType.phone,
                      formatter: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9\s]')),
                        CountryCodeFormatter(controller.selectedCode),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
