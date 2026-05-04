import 'package:flutter/material.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/helpers/utils/custom_themes.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color? color;
  final double fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final double? height;
  final int? maxLines;
  final TextDecoration? decoration;

  const CustomText(
      this.text, {
        this.color,
        this.fontSize = FontSize.s16,
        this.fontWeight = FontWeight.w300,
        this.textAlign,
        this.height,
        this.overflow,
        this.maxLines,
        this.decoration,
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.start,
      overflow: overflow,
      maxLines: maxLines,
      style: TextStyles().getSupDescriptionStyle().copyWith(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        decoration: decoration,

      ),
    );
  }
}
