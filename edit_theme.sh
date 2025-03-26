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
THEME_DIR="lib/themes"
THEME_CONTROLLER="$THEME_DIR/controllers/theme_controller.dart"
DARK_THEME="$THEME_DIR/dark_theme.dart"
LIGHT_THEME="$THEME_DIR/light_theme.dart"

# 📂 إنشاء المجلدات إذا لم تكن موجودة
mkdir -p "$THEME_DIR"

# 📝 التحقق من وجود `theme_controller.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$THEME_CONTROLLER" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new theme_controller.dart...${NC}"
  cat <<EOT > "$THEME_CONTROLLER"
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController with ChangeNotifier {
  final SharedPreferences? sharedPreferences;
  ThemeController({required this.sharedPreferences}) {
    _loadCurrentTheme();
  }

  bool _darkTheme = false;
  bool get darkTheme => _darkTheme;

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    sharedPreferences!.setBool("theme", _darkTheme);
    notifyListeners();
  }

  void _loadCurrentTheme() async {
    _darkTheme = sharedPreferences!.getBool("theme") ?? false;
    notifyListeners();
  }
}
EOT
  echo -e "${GREEN}✅ File $THEME_CONTROLLER created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $THEME_CONTROLLER already exists! Proceeding with updates...${NC}"
fi

# 📝 التحقق من وجود `dark_theme.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$DARK_THEME" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new dark_theme.dart...${NC}"
  cat <<EOT > "$DARK_THEME"
import 'package:flutter/material.dart';

ThemeData dark = ThemeData(
  fontFamily: 'TitilliumWeb',
  primaryColor: Color(0xFF1455AC),
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Color(0xFF000000),
  colorScheme: ColorScheme.dark(
    primary: Color(0xFF1455AC),
    secondary: Color(0xFF78BDFC),
  ),
);
EOT
  echo -e "${GREEN}✅ File $DARK_THEME created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $DARK_THEME already exists! Proceeding with updates...${NC}"
fi

# 📝 التحقق من وجود `light_theme.dart`، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$LIGHT_THEME" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new light_theme.dart...${NC}"
  cat <<EOT > "$LIGHT_THEME"
import 'package:flutter/material.dart';

ThemeData light({Color? primaryColor, Color? secondaryColor}) => ThemeData(
  fontFamily: 'TitilliumWeb',
  primaryColor: primaryColor ?? Color(0xFF1455AC),
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primary: Color(0xFF1455AC),
    secondary: secondaryColor ?? Color(0xFF004C8E),
  ),
);
EOT
  echo -e "${GREEN}✅ File $LIGHT_THEME created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $LIGHT_THEME already exists! Proceeding with updates...${NC}"
fi

echo -e "${GREEN}🎉 Theme files have been set up successfully! 🎉${NC}"
