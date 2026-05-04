#!/bin/bash

# 🎨 ألوان للمخرجات
GREEN='\033[0;32m'
NC='\033[0m' # بدون لون

# ✅ التأكد من أنك داخل مشروع Flutter
if [ ! -d "lib" ]; then
  echo "❌ This script must be run inside a Flutter project!"
  exit 1
fi

# 🏗️ إنشاء مجلد `core/di/`
mkdir -p lib/core/di

# 📄 إنشاء ملف `di_container.dart` وإضافة الكود إليه
cat <<EOT > lib/di_container.dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_it/get_it.dart';
import '../core/data/datasource/remote/dio/dio_client.dart';
import '../core/themes/controllers/theme_controller.dart';
import 'data/datasource/remote/dio/logging_interceptor.dart';
import 'helpers/network_info.dart';
import 'core/helpers/core/helpers/localization/controllers/localization_controller.dart';
import 'utils/app_constants.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ✅ Core
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => NetworkInfo(sl()));

  // ✅ Dio Client
  sl.registerLazySingleton(
    () => DioClient(
      AppConstants.baseUrl,
      sl(),
      loggingInterceptor: sl(),
      sharedPreferences: sl(),
    ),
  );

  // ✅ Controllers
  sl.registerFactory(() => ThemeController(sharedPreferences: sl()));
  sl.registerFactory(() => LocalizationController(sharedPreferences: sl(), dioClient: sl()));

  print("✅ Dependency Injection Initialized Successfully!");
}
EOT

echo -e "${GREEN}✅ di_container.dart has been created successfully!${NC}"
