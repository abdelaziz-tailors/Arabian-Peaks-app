import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/resources/ font_manager.dart';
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
class TextStyles {
  TextStyle getSupTitleStyle({double fontSize = 14}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      fontFamily: FontConstants.fontFamilyRegular,
    );
  }

  TextStyle getTitleStyle({double fontSize = 14}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      fontFamily: FontConstants.fontFamilyRegular,
    );
  }

  TextStyle getDisplayMediumStyle({double fontSize = 24}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        fontFamily: FontConstants.fontFamilyRegular,
    
    );
  }

  TextStyle getDisplayBoldStyle({double fontSize = 32}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        fontFamily: FontConstants.fontFamilyRegular,
    );
  }

  TextStyle getRegularStyle({double fontSize = 16}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        fontFamily: FontConstants.fontFamilyRegular,
    
    );
  }

  TextStyle getDescriptionStyle({double fontSize = 12}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        fontFamily: FontConstants.fontFamilyRegular);
  }
  TextStyle getSupDescriptionStyle({double fontSize = 16}) {
    return TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w300,
        fontFamily: FontConstants.fontFamilyRegular);
  }
}

extension TextCustom on TextStyle {
  ///use
  TextStyle textColor() => (this).copyWith(color: color ?? ColorResources.gray);
  TextStyle textCustomColor(Color? color) =>
      (this).copyWith(color: color ?? ColorResources.gray);
  TextStyle hintColor() => (this).copyWith(color: ColorResources.gray);
  TextStyle normalColor() => (this).copyWith(color: ColorResources.primaryColor);
  TextStyle activeColor() => (this).copyWith(color: ColorResources.second);
  TextStyle customColor(Color color) => (this).copyWith(color: color);
  TextStyle colorWhite() => (this).copyWith(color: Colors.white);
  TextStyle activeLiteColor() => (this).copyWith(color: ColorResources.second);
  TextStyle errorStyle() => (this).copyWith(color: ColorResources.errorColor);
  TextStyle hintStyle() => (this).copyWith(color: ColorResources.second);

  TextStyle textFamily({String? fontFamily}) =>
      (this).copyWith(fontFamily: fontFamily);
  TextStyle boldStyle() => (this).copyWith(fontWeight: FontWeight.bold);
  TextStyle boldBlackStyle() =>
      (this).copyWith(fontWeight: FontWeight.bold, color: Colors.black);
  TextStyle boldLiteStyle() => (this).copyWith(fontWeight: FontWeight.w500);
  TextStyle blackStyle() => (this).copyWith(color: Colors.black);
  TextStyle underLineStyle() =>
      (this).copyWith(decoration: TextDecoration.underline);
  TextStyle lineThroughStyle() =>
      (this).copyWith(decoration: TextDecoration.lineThrough);
  TextStyle ellipsisStyle({int line = 1}) => (this).copyWith(
    overflow: TextOverflow.ellipsis,
  );
  TextStyle heightStyle({double height = 1}) => (this).copyWith(height: height);
  TextStyle shadows() => (this).copyWith(
    shadows: <Shadow>[
      const Shadow(
        offset: Offset(0.0, 3.0),
        blurRadius: 3.0,
        color: Colors.grey,
      ),
      const Shadow(
        offset: Offset(0.0, 0.0),
        blurRadius: 8.0,
        color: Colors.grey,
      )
    ],
  );

  TextStyle semiBoldStyle({double height = 1}) => (this).copyWith(
    fontWeight: FontWeight.w600,
  );

  ///use
  TextStyle titleStyle({double fontSize = FontSize.s20}) => (this).copyWith(
      fontSize: fontSize,
      color: Colors.black,
      fontWeight: FontWeight.w700,
      fontFamily: FontConstants.fontFamilyBold);
  TextStyle bodyStyle({double fontSize = FontSize.s14}) => (this).copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      fontFamily: FontConstants.fontFamilyRegular);
  TextStyle regularStyle({double fontSize = 14}) => (this).copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      fontFamily: FontConstants.fontFamilyRegular);
  TextStyle descriptionStyle({double fontSize = 12}) => (this).copyWith(
      fontSize: fontSize,
      color: Colors.black,
      fontWeight: FontWeight.w300,
      fontFamily: FontConstants.fontFamilyRegular);
}

///round a double
extension Ex on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}
