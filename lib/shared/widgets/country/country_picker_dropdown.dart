
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../utils/custom_themes.dart';
import '../../component/button/custom_button.dart';
import 'controller/country_controller.dart';

class CountryPickerDropdown extends StatefulWidget {
  const CountryPickerDropdown({super.key});

  @override
  State<CountryPickerDropdown> createState() => _CountryPickerDropdownState();
}

class _CountryPickerDropdownState extends State<CountryPickerDropdown> {


  void _showCountryPicker(BuildContext context) async {
    final countryController = Provider.of<CountryController>(context, listen:  false) ;
    String tempSelectedCode = countryController.selectedCode; // تحديده خارج StatefulBuilder

    final String? code = await showModalBottomSheet(
      context: context,
      isScrollControlled: true, // ✅ يسمح بالتحكم في الارتفاع
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5, // ✅ يبدأ من 50% من الشاشة
          minChildSize: 0.3, // ✅ أقل ارتفاع يمكن أن يصل له
          maxChildSize: 0.9, // ✅ يمكن تمديده حتى 90% من الشاشة
          expand: false,
          builder: (context, scrollController) {
            return StatefulBuilder(
              builder: (context, setState) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 4,
                        decoration: BoxDecoration(
                          color: ColorResources.primaryColor2700,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Container(),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              SystemNavigator.pop();
                            }, // Keeps it always enabled
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: ColorResources.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: SvgPicture.asset('assets/svg/CloseIcon.svg'),
                            ),
                          ),
                        ],
                      ),

                      Text(
                        "Select Country",
                        style: TextStyles().getRegularStyle(),
                      ),
                      const SizedBox(height: 16),

                      // ✅ جعل القائمة قابلة للسحب
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController, // ✅ يسمح بالسحب
                          itemCount: countryController.countries.length,
                          itemBuilder: (context, index) {
                            var country = countryController.countries[index];
                            bool isSelected = tempSelectedCode == country["code"];

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  tempSelectedCode = country["code"]!;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isSelected
                                        ? ColorResources.primaryColor2700
                                        : Colors.grey.shade300,
                                  ),
                                  color: isSelected
                                      ? Colors.blue.withOpacity(0.1)
                                      : Colors.white,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      country["flag"]!,
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      country["code"]!,
                                      style: TextStyles().getSupDescriptionStyle(),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        country["name"]!,
                                        style: TextStyles().getSupDescriptionStyle(
                                            fontSize: 13),
                                      ),
                                    ),
                                    if (isSelected)
                                      Icon(Icons.check_circle,
                                          color: ColorResources.primaryColor2700,
                                          size: 24),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 16),
                      CustomButton(
                        onTap: () {
                          Navigator.pop(context, tempSelectedCode);
                        },
                        title: "Confirm",
                        textColor: Colors.white,
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );


    // ✅ تحديث القيمة عند الخروج من الـ BottomSheet
    if (code != null) {
      setState(() {
        countryController.selectedCode = code;
        countryController.selectedCountry = countryController.countries
            .firstWhere((country) => country["code"] == code)["name"]!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final countryController = Provider.of<CountryController>(context, listen:  false) ;

    return GestureDetector(
      onTap: () => _showCountryPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 18,
              spreadRadius: 0,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
        countryController.countries
                  .firstWhere((country) => country["code"] == countryController.selectedCode)["flag"]!,
              style: TextStyles().getRegularStyle(),
            ),
            SizedBox(width: 4),
            Text(
              countryController.selectedCode,
              style: TextStyles().getTitleStyle(),
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
