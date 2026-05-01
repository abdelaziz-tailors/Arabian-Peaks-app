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

# 📂 تحديد مسار الملف الصحيح
FILE_PATH="lib/core/helpers/utils/app_constants.dart"

# 📂 إنشاء المجلدات إذا لم تكن موجودة
mkdir -p lib/utils

# 📝 التحقق من وجود الملف، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$FILE_PATH" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new app_constants.dart...${NC}"
  cat <<EOT > "$FILE_PATH"
import '../core/helpers/localization/models/language_model.dart';

class AppConstants {
  static const String baseUrl = "https://api.example.com";
  static const String userLoginToken = "user_token";
  static const String countryCode = "country_code";
  static const String langKey = "lang";
  static const String languageCode = 'language_code';
  static List<LanguageModel> languages = [
    LanguageModel( languageName: 'English', countryCode: 'US', languageCode: 'en'),
    LanguageModel(languageName: 'Arabic', countryCode: 'SA', languageCode: 'ar'),
  ];

}
EOT
  echo -e "${GREEN}✅ File $FILE_PATH created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $FILE_PATH already exists! Proceeding with updates...${NC}"
fi

# ✏️ تحديث `baseUrl` في `app_constants.dart` إذا كان موجودًا
sed -i '' 's#static const String baseUrl = .*#static const String baseUrl = "https://api.example.com";#g' "$FILE_PATH"

echo -e "${GREEN}✅ app_constants.dart has been updated successfully!${NC}"
