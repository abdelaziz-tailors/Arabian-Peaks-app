import 'package:flutter/material.dart';

import '../../../utils/custom_themes.dart';

class DepartmentNotFound  extends StatelessWidget {
  final String title ;
  const DepartmentNotFound ({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(child: Image.asset('assets/images/not_found.png')),
        SizedBox(
          height: 32,
        ),
        Center(
          child: Text(
            title,
            style: TextStyles().getTitleStyle(),
          ),
        ),
        SizedBox(
          height: 16,
        ),
        Center(
          child: Text(
            'You have nothing on your list yet.\nItn\'s never too late to change it',
            style: TextStyles().getSupDescriptionStyle(),
          ),
        ),
      ],
    );
  }

}
