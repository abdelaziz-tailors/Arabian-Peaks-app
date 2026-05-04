#!/bin/bash

# 🎨 ألوان للمخرجات
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # بدون لون

# ✅ التأكد من أنك داخل مشروع Flutter
if [ ! -d "lib" ]; then
  echo -e "${RED}❌ This script must be run inside a Flutter project!${NC}"
  exit 1
fi

# 📂 تحديد مسارات الملفات الصحيحة
LOCALIZATION_DIR="lib/localization"
LOCALIZATION_CONTROLLER="$LOCALIZATION_DIR/controllers/localization_controller.dart"
LANGUAGE_MODEL="$LOCALIZATION_DIR/models/language_model.dart"
APP_LOCALIZATION="$LOCALIZATION_DIR/app_localization.dart"
LANGUAGE_CONSTRAINTS="$LOCALIZATION_DIR/language_constrants.dart"

# 📂 إنشاء المجلدات إذا لم تكن موجودة
mkdir -p "$LOCALIZATION_DIR"

# 📝 التحقق من وجود `localization_controller.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$LOCALIZATION_CONTROLLER" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new localization_controller.dart...${NC}"
  cat <<EOT > "$LOCALIZATION_CONTROLLER"
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/data/datasource/remote/dio/dio_client.dart';
import '../../core/helpers/utils/app_constants.dart';

class LocalizationController extends ChangeNotifier {
  final SharedPreferences? sharedPreferences;
  final DioClient? dioClient;

  LocalizationController({required this.sharedPreferences, required this.dioClient}) {
    _loadCurrentLanguage();
  }

  Locale _locale = Locale(AppConstants.languages[0].languageCode!, AppConstants.languages[0].countryCode);
  bool _isLtr = true;
  int? _languageIndex;

  Locale get locale => _locale;
  bool get isLtr => _isLtr;
  int? get languageIndex => _languageIndex;

  void setLanguage(Locale locale) {
    _locale = locale;
    _isLtr = _locale.languageCode != 'ar';
    dioClient!.updateHeader(null, locale.countryCode);
    for(int index=0; index<AppConstants.languages.length; index++) {
      if(AppConstants.languages[index].languageCode == locale.languageCode) {
        _languageIndex = index;
        break;
      }
    }
    _saveLanguage(_locale);
    notifyListeners();
  }

  _loadCurrentLanguage() async {
    _locale = Locale(sharedPreferences!.getString(AppConstants.languageCode) ?? AppConstants.languages[0].languageCode!,
        sharedPreferences!.getString(AppConstants.countryCode) ?? AppConstants.languages[0].countryCode);
    _isLtr = _locale.languageCode != 'ar';
    for(int index=0; index<AppConstants.languages.length; index++) {
      if(AppConstants.languages[index].languageCode == locale.languageCode) {
        _languageIndex = index;
        break;
      }
    }
    notifyListeners();
  }

  _saveLanguage(Locale locale) async {
    sharedPreferences!.setString(AppConstants.languageCode, locale.languageCode);
    sharedPreferences!.setString(AppConstants.countryCode, locale.countryCode!);
  }

  String? getCurrentLanguage() {
    return sharedPreferences!.getString(AppConstants.countryCode) ?? "US";
  }
}
EOT
  echo -e "${GREEN}✅ File $LOCALIZATION_CONTROLLER created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $LOCALIZATION_CONTROLLER already exists! Proceeding with updates...${NC}"
fi

# 📝 التحقق من وجود `language_model.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$LANGUAGE_MODEL" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new language_model.dart...${NC}"
  cat <<EOT > "$LANGUAGE_MODEL"
class LanguageModel {
  String? languageName;
  String? languageCode;
  String? countryCode;

  LanguageModel({this.languageName, this.countryCode, this.languageCode});
}
EOT
  echo -e "${GREEN}✅ File $LANGUAGE_MODEL created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $LANGUAGE_MODEL already exists! Proceeding with updates...${NC}"
fi

# 📝 التحقق من وجود `app_localization.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$APP_LOCALIZATION" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new app_localization.dart...${NC}"
  cat <<EOT > "$APP_LOCALIZATION"
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalization {
  AppLocalization(this.locale);

  final Locale locale;

  static AppLocalization? of(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization);
  }

  late Map<String, String> _localizedValues;

  Future<void> load() async {
    # shellcheck disable=SC2154
    String jsonStringValues = await rootBundle.loadString('assets/language/${locale.languageCode}.json');
    Map<String, dynamic> mappedJson = json.decode(jsonStringValues);
    _localizedValues = mappedJson.map((key, value) => MapEntry(key, value.toString()));
  }

  String? translate(String? key) {
    return _localizedValues[key!];
  }
}
EOT
  echo -e "${GREEN}✅ File $APP_LOCALIZATION created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $APP_LOCALIZATION already exists! Proceeding with updates...${NC}"
fi

# 📝 التحقق من وجود `language_constrants.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$LANGUAGE_CONSTRAINTS" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new language_constrants.dart...${NC}"
  cat <<EOT > "$LANGUAGE_CONSTRAINTS"
import 'package:flutter/material.dart';
import 'app_localization.dart';

String? getTranslated(String? key, BuildContext context) {
  return AppLocalization.of(context)!.translate(key);
}
EOT
  echo -e "${GREEN}✅ File $LANGUAGE_CONSTRAINTS created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $LANGUAGE_CONSTRAINTS already exists! Proceeding with updates...${NC}"
fi

echo -e "${GREEN}🎉 Localization files have been set up successfully! 🎉${NC}"
