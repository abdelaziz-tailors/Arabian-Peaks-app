import 'package:arabian_peaks_app/core/themes/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ColorResources {
  static Color getYellow(BuildContext context) {
    return Provider.of<ThemeController>(context).darkTheme
        ? const Color(0xFF916129)
        : const Color(0xFFFE961C);
  }

  static const Color primaryColor = Color(0xff146AA1);
  static const Color gray = Color(0xff777777);
  static const Color gray2 = Color(0xffF5F5F5);
  static const Color gray3 = Color(0xff747474);
  static const Color gray4 = Color(0xff797979);
  static const Color darkGray = Color(0xff777777);
  static const Color hintText = Color(0xffD9D9DE);
  static const Color ofWhite = Color(0xffF6F6F6);
  static const Color grayLight = Color(0xffF5F5F5);
  static const Color lightGray = Color(0xffD1D1D6);
  static const Color primaryColor600 = Color(0xff225FA7);
  static const Color black950 = Color(0xff2E2E34);

  static const Color primaryLightColor = Color(0xffC0E2F7);
  static const Color primaryColor700 = Color(0xff1D4C87);
  static const Color primaryColor900 = Color(0xff1C395E);
  static const Color primaryColor2700 = Color(0xff146AA1);
  static const Color pointCared = Color(0xff7F7F7F);

  static const Color inactiveColor = Color(0xffB9E5B3);
  static Color borderColor = Color(0xffF3F3F3);
  static const Color secondColor = Color(0xffEFE9FB);
  static const Color backgroundColor = Color(0xffFEF4EB);
  static const Color orderDetailsCaredColor = Color(0xffF4FBF3);
  static const Color grayTextField = Color(0xffEEEEEE);
  static const Color main10 = Color(0xffEEF2F8);
  static const Color main05 = Color(0xffF4FAFA);
  static const Color main20 = Color(0xffD4EAEC);
  static const Color black = Color(0xff1F1F1F);
  static const Color green = Color(0xffE5FFF0);
  static const Color green2 = Color(0xff099C47);
  static const Color green3 = Color(0xff01B89B);
  static const Color orange = Color(0xffFFF7E5);
  static const Color pending = Color(0xffFBFCC5);
  static const Color pend = Color(0xffFFEAC0);
  static const Color upcoming = Color(0xff93B8FF);
  static const Color completed = Color(0xffE3F0FB);
  static const Color noShow = Color(0xffFFD0D7);
  static const Color pink = Color(0xffFFE5E9);
  static const Color semeBlack = Color(0xff2F2D2E);
  static const Color white = Color(0xffFFFFFF);
  static const Color whiteCard = Color(0xffF9F9F9);
  static const Color second = Color(0xffFFD200);
  static const Color errorColor = Color(0xffc52828);
  static const Color blue = Color(0xffE5F5FF);
  static const Color second30 = Color(0x4dB9E5B3);
  static const Color hintColor = Color(0xffAAAAAA);
  static Color detailsCardColor = Color(0xffFFEEEC);
  static Color textColor = Color(0xff666B88);
  static Color text1Color = Color(0xff49464D);
  static Color backColor = Color(0xffFEF4EB);
  static Color containerGrayColor = Color(0xffF8F8F8);
  static Color confirmedColor = Color(0xffE2FBF4);
  static Color confirmedTextColor = Color(0xff18BA92);
  static Color canceledColor = Color(0xffFDE4E4);
  static Color canceledTextColor = Color(0xffF42829);
}
