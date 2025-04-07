import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';
import '../controller/boat_details_controller.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<BoatDetailsController>(context);
    final boatDetails = viewModel.getBoatDetailsModel?.data;

    if (boatDetails == null) {
      return const Center(child: Text("No Features Available"));
    }

    final List<String> features = [
      "${getTranslated('model', context)}: ${boatDetails.model}",
      "${getTranslated('capacity', context)}: ${boatDetails.passengersCapacity} ${getTranslated('passenger', context)}",
      "${getTranslated('shape', context)}: ${boatDetails.boatShape}",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        padding: const EdgeInsets.all(0),
        shrinkWrap: true, // Ensures GridView doesn't take full screen height
        physics:
        const NeverScrollableScrollPhysics(), // Prevents scrolling inside GridView
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 items per row
          crossAxisSpacing: 10, // Horizontal spacing
          mainAxisSpacing: 10, // Vertical spacing
          childAspectRatio: 5, // Controls item width-to-height ratio
        ),
        itemCount: features.length,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0XFFF2F7FD), // Background color
              borderRadius: BorderRadius.circular(12), // Rounded corners
            ),
            child: Center(
              child: Text(
                features[index],
                style: TextStyles().getTitleStyle(),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}
