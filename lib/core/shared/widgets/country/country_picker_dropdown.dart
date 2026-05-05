import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../component/button/custom_button.dart';

class CountryPickerDropdown extends StatefulWidget {
  final TextEditingController? phoneNumber;
  const CountryPickerDropdown({super.key, this.phoneNumber});

  @override
  State<CountryPickerDropdown> createState() => _CountryPickerDropdownState();
}

class _CountryPickerDropdownState extends State<CountryPickerDropdown> {
  void _showCountryPicker(BuildContext context) async {
    final countryController = Provider.of<AuthController>(
      context,
      listen: false,
    );
    String tempSelectedCode = countryController.selectedCode;

    final String? code = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 0.9,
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
                              Navigator.pop(context);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: ColorResources.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: SvgPicture.asset(
                                'assets/svg/CloseIcon.svg',
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Select Country",
                        style: TextStyles().getRegularStyle(),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child:
                            countryController.countries.isEmpty
                                ? const Center(
                                  child: Text("No countries available"),
                                )
                                : ListView.builder(
                                  controller: scrollController,
                                  itemCount: countryController.countries.length,
                                  itemBuilder: (context, index) {
                                    var country =
                                        countryController.countries[index];
                                    bool isSelected =
                                        tempSelectedCode == country["code"];

                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          tempSelectedCode = country["code"]!;
                                        });
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 6,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color:
                                                isSelected
                                                    ? ColorResources
                                                        .primaryColor2700
                                                    : Colors.grey.shade300,
                                          ),
                                          color:
                                              isSelected
                                                  ? Colors.blue.withValues(
                                                    alpha: 0.1,
                                                  )
                                                  : Colors.white,
                                        ),
                                        child: Row(
                                          children: [
                                            CachedNetworkImage(
                                              imageUrl:
                                                  country["flag"] ??
                                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbFLBJ1tPBbZ5ipQKJFuBFYICLZE4IXGI49g&s',
                                              width: 24,
                                              height: 24,
                                              errorWidget:
                                                  (_, _, _) => Image.network(
                                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbFLBJ1tPBbZ5ipQKJFuBFYICLZE4IXGI49g&s',
                                                    width: 24,
                                                    height: 24,
                                                  ),
                                            ),
                                            const SizedBox(width: 12),
                                            Text(
                                              country["code"] ?? "",
                                              style:
                                                  TextStyles()
                                                      .getSupDescriptionStyle(),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                country["name"] ?? "",
                                                style: TextStyles()
                                                    .getSupDescriptionStyle(
                                                      fontSize: 13,
                                                    ),
                                              ),
                                            ),
                                            if (isSelected)
                                              Icon(
                                                Icons.check_circle,
                                                color:
                                                    ColorResources
                                                        .primaryColor2700,
                                                size: 24,
                                              ),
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

    if (code != null) {
      setState(() {
        countryController.selectedCode = code;
        if (countryController.countries.isNotEmpty) {
          countryController.selectedCountry =
              countryController.countries.firstWhere(
                (country) => country["code"] == code,
                orElse: () => countryController.countries.first,
              )["name"]!;
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();

    final controller = Provider.of<AuthController>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      String fullPhoneNumberFromBackend = widget.phoneNumber?.text ?? '';

      if (controller.selectedCode.isEmpty && controller.countries.isNotEmpty) {
        controller.setCountryByPhoneNumber(fullPhoneNumberFromBackend);

        // fallback
        if (controller.selectedCode.isEmpty) {
          controller.selectedCode = "+20";
          controller.selectedCountry =
              controller.countries.firstWhere(
                (c) => c["code"] == "+20",
                orElse: () => controller.countries.first,
              )["name"]!;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final countryController = Provider.of<AuthController>(
      context,
      listen: false,
    );

    if (countryController.countries.isEmpty) {
      return Skeletonizer(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text("No country data"),
        ),
      );
    }

    // fallback
    final selectedCountry = countryController.countries.firstWhere(
      (country) => country["code"] == countryController.selectedCode,
      orElse: () => countryController.countries.first,
    );

    return GestureDetector(
      onTap: () => _showCountryPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 18,
              spreadRadius: 0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CachedNetworkImage(
              imageUrl: selectedCountry["flag"] ?? "",
              width: 24,
              height: 24,
              errorWidget:
                  (_, _, _) => Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbFLBJ1tPBbZ5ipQKJFuBFYICLZE4IXGI49g&s',
                    width: 24,
                    height: 24,
                  ),
            ),
            const SizedBox(width: 4),
            Text(
              selectedCountry["code"] ?? "",
              style: TextStyles().getTitleStyle(),
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
