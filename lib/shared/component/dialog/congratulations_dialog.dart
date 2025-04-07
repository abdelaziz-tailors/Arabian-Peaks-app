import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../utils/custom_text.dart';
import '../../../utils/custom_themes.dart';
import '../button/custom_button.dart';


class CongratulationsDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final Color? buttonColor ;
  final Color? textButtonColor ;
  final String?  iconButtonColor ;
  final VoidCallback onTap;

  const CongratulationsDialog({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onTap, this.buttonColor, this.textButtonColor, this.iconButtonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xffFCFCFC),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36.0)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/svg_icon/congratulations.svg', // Replace with your success icon path
            ),
            const SizedBox(height: 16),
            CustomText(
              title,
              fontSize: 26,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
              color: ColorResources.primaryColor2700,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyles().getSupDescriptionStyle(),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomButton(
              onTap: onTap,
              title: buttonText,
              textColor: textButtonColor??Colors.white,
              color: buttonColor??ColorResources.primaryColor2700,
              icon: iconButtonColor ,
            ),
          ],
        ),
      ),
    );
  }
}