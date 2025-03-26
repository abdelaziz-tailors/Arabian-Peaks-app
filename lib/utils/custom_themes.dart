import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../themes/controllers/theme_controller.dart';

const titleSemiLight = TextStyle(
    fontFamily: 'Alexandria',
    fontSize: 12,
    fontWeight: FontWeight.w300
);
const titleRegular = TextStyle(
  fontFamily: 'Alexandria',
  fontWeight: FontWeight.w500,
  fontSize: 14,

);
const titleHeader = TextStyle(
  fontFamily: 'Alexandria',
  fontWeight: FontWeight.w600,
  fontSize: 16,

);
const titleSemiBold = TextStyle(
  fontFamily: 'Alexandria',
  fontSize: 12,
  fontWeight: FontWeight.w600,
);

const titilliumBold = TextStyle(
  fontFamily: 'Alexandria',
  fontSize: 14,
  fontWeight: FontWeight.w700,
);
const titilliumItalic = TextStyle(
  fontFamily: 'Alexandria',
  fontSize: 14,
  fontStyle: FontStyle.italic,
);

const textRegular = TextStyle(
  fontFamily: 'Alexandria',
  fontWeight: FontWeight.w300,
  fontSize: 14,
);

const textMedium = TextStyle(
    fontFamily: 'Alexandria',
    fontSize: 14,
    fontWeight: FontWeight.w500
);
const textBold = TextStyle(
    fontFamily: 'Alexandria',
    fontSize: 14,
    fontWeight: FontWeight.w600
);

const robotoBold = TextStyle(
  fontFamily: 'Alexandria',
  fontSize: 14,
  fontWeight: FontWeight.w700,
);


class ThemeShadow {
  static List <BoxShadow> getShadow(BuildContext context) {
    List<BoxShadow> boxShadow =  [BoxShadow(color: Provider.of<ThemeController>(context, listen: false).darkTheme? Colors.black26:
    Theme.of(context).primaryColor.withOpacity(.075), blurRadius: 5,spreadRadius: 1,offset: const Offset(1,1))];
    return boxShadow;
  }
}