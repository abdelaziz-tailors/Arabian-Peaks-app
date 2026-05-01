import 'package:flutter/material.dart';

import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/helpers/utils/custom_themes.dart';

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
            context.strings.empty_list_message,
            style: TextStyles().getSupDescriptionStyle(),
          ),
        ),
      ],
    );
  }

}
