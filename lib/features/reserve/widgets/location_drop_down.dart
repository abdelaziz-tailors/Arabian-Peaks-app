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
}
