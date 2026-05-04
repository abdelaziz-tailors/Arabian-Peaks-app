import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/helpers/utils/custom_themes.dart';

class NoDataFoundScreen extends StatelessWidget {
  const NoDataFoundScreen({super.key, required this.text, required this.desc,  this.icon});
  final String text;
  final String desc;
  final String? icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(icon??'assets/svg/no_bookings.svg'),
        SizedBox(
          height: 28,
        ),
        Text(
          text,
          style: TextStyles().getSupTitleStyle(fontSize: 20),
        ),
        SizedBox(
          height: 12,
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal:  24),
          child: Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyles().getSupTitleStyle().copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ],
    );
  }
}
