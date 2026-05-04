import 'package:arabian_peaks_app/core/resources/font_manager.dart';
import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/themes/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

String getLangCode(BuildContext context) => Localizations.localeOf(context).languageCode;

TextStyle titleSemiLight() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s12,
  fontWeight: FontWeightManager.extraLight,
);

TextStyle titleRegular() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontWeight: FontWeightManager.semiRegular,
  fontSize: FontSize.s14,
);

TextStyle titleHeader() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontWeight: FontWeightManager.regular,
  fontSize: FontSize.s16,
);

TextStyle titleSemiBold() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s12,
  fontWeight: FontWeightManager.regular,
);

TextStyle titilliumBold() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s14,
  fontWeight: FontWeightManager.medium,
);

TextStyle titilliumItalic() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s14,
  fontStyle: FontStyle.italic,
);

TextStyle textRegular() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontWeight: FontWeightManager.extraLight,
  fontSize: FontSize.s14,
);

TextStyle textMedium() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s14,
  fontWeight: FontWeightManager.semiRegular,
);

TextStyle textBold() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s14,
  fontWeight: FontWeightManager.regular,
);

TextStyle robotoBold() => TextStyle(
  fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
  fontSize: FontSize.s14,
  fontWeight: FontWeightManager.medium,
);

class ThemeShadow {
  static List<BoxShadow> getShadow(BuildContext context) {
    return [
      BoxShadow(
        color: Provider.of<ThemeController>(context, listen: false).darkTheme
            ? Colors.black26
            : Theme.of(context).primaryColor.withValues(alpha:.075),
        blurRadius: 5,
        spreadRadius: 1,
        offset: const Offset(1, 1),
      ),
    ];
  }
}

class TextStyles {
  TextStyle getSupTitleStyle({double fontSize = FontSize.s14}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.light,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getTitleStyle({double fontSize = FontSize.s14}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.semiRegular,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getDisplayMediumStyle({double fontSize = FontSize.s24}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.regular,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getDisplayBoldStyle({double fontSize = FontSize.s32}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.medium,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getRegularStyle({double fontSize = FontSize.s16}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.regular,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getDescriptionStyle({double fontSize = FontSize.s12}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.semiRegular,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }

  TextStyle getSupDescriptionStyle({double fontSize = FontSize.s16}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeightManager.extraLight,
      fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),
    );
  }
}

extension TextCustom on TextStyle {
  TextStyle textColor() => copyWith(color: color ?? ColorResources.gray);
  TextStyle textCustomColor(Color? color) => copyWith(color: color ?? ColorResources.gray);
  TextStyle hintColor() => copyWith(color: ColorResources.gray);
  TextStyle normalColor() => copyWith(color: ColorResources.primaryColor);
  TextStyle activeColor() => copyWith(color: ColorResources.second);
  TextStyle customColor(Color color) => copyWith(color: color);
  TextStyle colorWhite() => copyWith(color: Colors.white);
  TextStyle activeLiteColor() => copyWith(color: ColorResources.second);
  TextStyle errorStyle() => copyWith(color: ColorResources.errorColor);
  TextStyle hintStyle() => copyWith(color: ColorResources.second);
  TextStyle textFamily({String? fontFamily}) => copyWith(fontFamily: fontFamily);
  TextStyle boldStyle() => copyWith(fontWeight: FontWeight.bold);
  TextStyle boldBlackStyle() => copyWith(fontWeight: FontWeight.bold, color: Colors.black);
  TextStyle boldLiteStyle() => copyWith(fontWeight: FontWeight.w500);
  TextStyle blackStyle() => copyWith(color: Colors.black);
  TextStyle underLineStyle() => copyWith(decoration: TextDecoration.underline);
  TextStyle lineThroughStyle() => copyWith(decoration: TextDecoration.lineThrough);
  TextStyle ellipsisStyle({int line = 1}) => copyWith(overflow: TextOverflow.ellipsis);
  TextStyle heightStyle({double height = 1}) => copyWith(height: height);
  TextStyle shadows() => copyWith(
    shadows: const <Shadow>[
      Shadow(offset: Offset(0.0, 3.0), blurRadius: 3.0, color: Colors.grey),
      Shadow(offset: Offset(0.0, 0.0), blurRadius: 8.0, color: Colors.grey),
    ],
  );
  TextStyle semiBoldStyle({double height = 1}) => copyWith(fontWeight: FontWeight.w600);
  TextStyle titleStyle({double fontSize = FontSize.s20}) => copyWith(
    fontSize: fontSize,
    color: Colors.black,
    fontWeight: FontWeight.w700,
    fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),

  );
  TextStyle bodyStyle({double fontSize = FontSize.s14}) => copyWith(
    fontSize: fontSize,
    fontWeight: FontWeight.w400,
    fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),

  );
  TextStyle regularStyle({double fontSize = 14}) => copyWith(
    fontSize: fontSize,
    fontWeight: FontWeight.w400,
    fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),

  );
  TextStyle descriptionStyle({double fontSize = 12}) => copyWith(
    fontSize: fontSize,
    color: Colors.black,
    fontWeight: FontWeight.w300,
    fontFamily: FontConstants.getFontFamily(getLangCode(Get.context!)),

  );
}

extension Ex on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}
