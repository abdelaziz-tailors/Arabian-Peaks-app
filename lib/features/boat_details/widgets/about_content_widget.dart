import 'package:flutter/material.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';
import 'feature_grid_widget.dart';
import 'show_more_test_widget.dart';

class AboutContent extends StatelessWidget {
  const AboutContent({super.key, required this.desc});
  final String desc;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('${getTranslated('description', context)}',
                style: TextStyles().getTitleStyle().copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16
                )
                ),
          ),
          SizedBox(
            height: 8,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: ShowMoreTextWidget(
              text: desc,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('${getTranslated('specifications', context)}',
                style:TextStyles().getTitleStyle().copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16
                )),
          ),
          SizedBox(
            height: 8,
          ),
          const FeatureGrid(),
        ],
      ),
    );
  }
}
