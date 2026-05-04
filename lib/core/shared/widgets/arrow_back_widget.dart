import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../app/main.dart';

class ArrowBackWidget extends StatelessWidget {
  final String icon ;
  final double? width;
  final double? height;

  const ArrowBackWidget({super.key, required this.icon, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Transform.flip(
      flipX: prefs?.getString('lang') == 'ar' ? true : false,
      child: SvgPicture.asset(icon,
          width: width??50, height:  height??50),
    );
  }
}
