#!/bin/bash

# 🎨 ألوان للمخرجات
GREEN='\033[0;32m'
NC='\033[0m' # بدون لون

# ✅ التأكد من أنك داخل مشروع Flutter
if [ ! -d "lib" ]; then
  echo "❌ This script must be run inside a Flutter project!"
  exit 1
fi

# 🏗️ إنشاء المجلدات الأساسية داخل lib/
mkdir -p lib/{data,helpers,interfaces,localization,themes,notification,utils}
mkdir -p lib/notification/controllers
mkdir -p lib/core/themes/controllers
mkdir -p lib/localization/{controllers,models}
mkdir -p lib/data/{datasource,models}
mkdir -p lib/data/datasource/{local,remote}
mkdir -p lib/data/datasource/remote/{dio,exception}
mkdir -p lib/core/shared/widgets
# 📄 إنشاء الملفات الأساسية داخل lib/
touch lib/di_container.dart
touch lib/core/helpers/utils/{size_utils.dart,app_constants.dart,strings.dart,colors.dart,images.dart,custom_themes.dart}
touch lib/notification/controllers/notification_controller.dart
touch lib/notification/my_notification.dart
touch lib/core/themes/
touch lib/core/interfaces/repo_interface.dart
touch lib/helpers/api_checker.dart
touch lib/data/datasource/remote/exception/api_error_handler.dart
echo -e "${GREEN}✅ Project structure created successfully!${NC}"

# 🏗️ إنشاء مجلدات assets في جذر المشروع
mkdir -p assets/{images,svg,language,fonts}

# 📄 إنشاء ملفات افتراضية داخل assets للتأكد من رفعها إلى Git
touch assets/images/.gitkeep
touch assets/svg/.gitkeep
touch assets/language/en.json
touch assets/language/ar.json
touch assets/fonts/.gitkeep

echo -e "${GREEN}✅ Assets folders created successfully!${NC}"

# 📌 تحديث `pubspec.yaml` فقط إذا لم يكن `flutter:` موجودًا
if ! grep -q "flutter:" pubspec.yaml; then
  echo -e "${GREEN}📦 Updating pubspec.yaml...${NC}"

  cat <<EOT >> pubspec.yaml

  assets:
    - assets/images/
    - assets/svg/
    - assets/language/
  fonts:
    - family: CustomFont
      fonts:
        - asset: assets/fonts/CustomFont-Regular.ttf
        - asset: assets/fonts/CustomFont-Bold.ttf
          weight: 700
EOT

  echo -e "${GREEN}✅ pubspec.yaml updated successfully!${NC}"
else
  echo -e "${GREEN}⚠️ pubspec.yaml already contains 'flutter:' section. Skipping update.${NC}"
fi

# 📌 إضافة الحزم المطلوبة
echo -e "${GREEN}📦 Adding required packages...${NC}"

flutter pub add provider get dio shared_preferences flutter_local_notifications firebase_core firebase_messaging connectivity_plus path_provider get_it fluttertoast flutter_native_splash flutter_svg carousel_slider logger image_picker path file_picker flutter_launcher_icons shimmer url_launcher permission_handler cached_network_image

echo -e "${GREEN}✅ Packages added successfully!${NC}"

# 🔹 تشغيل pub get لجلب التعديلات
flutter pub get

echo -e "${GREEN}🎉 The project has been successfully configured with assets! 🎉${NC}"
