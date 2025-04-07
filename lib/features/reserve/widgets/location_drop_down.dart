import 'package:arabian_peaks_app/features/reserve/controller/reserve_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../localization/language_constrants.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../company/screens/regions_screen.dart';


class LocationDropDown extends StatelessWidget {
  const LocationDropDown({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ReserveController>(context);

    return GestureDetector(
      onTap: (){
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return RegionsScreen(
                controller: controller.locationController,
              );
            }
          )
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          controller.selectedCountry ?? '${getTranslated('location', context)}',
          style: TextStyles().getSupTitleStyle().copyWith(
            color: controller.selectedCountry == null ? ColorResources.hintText : ColorResources.black,
          ),
        ),
      ),
    );
  }

  void _showCountryPicker(BuildContext context, ReserveController controller) async {
    final model = controller.regionsModel?.data;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorResources.grayLight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          minChildSize: 0.3,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: ColorResources.primaryColor2700,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "${getTranslated('select_location', context)}",
                    style: TextStyles().getRegularStyle(),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: model != null
                        ? ListView.builder(
                      controller: scrollController,
                      itemCount: model.length,
                      itemBuilder: (context, index) {
                        var country = model[index];
                        return GestureDetector(
                          onTap: () {
                            controller.selectedCountry = country.title;
                            controller.locationController.text = '${country.id}';
                            Navigator.pop(context);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: controller.selectedCountry == country.title ? ColorResources.primaryColor2700 : Colors.white,
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/svg/LocationIcon.svg',
                                  color: controller.selectedCountry == country.title
                                      ? Colors.white
                                      : ColorResources.primaryColor2700,
                                ),
                                SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    country.title ?? '',
                                    style: TextStyles().getTitleStyle().copyWith(
                                      color: controller.selectedCountry == country.title
                                          ? Colors.white
                                          : ColorResources.primaryColor2700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                        : const SizedBox(),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
