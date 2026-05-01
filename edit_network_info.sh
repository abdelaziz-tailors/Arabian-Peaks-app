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
FILE_PATH="lib/helpers/network_info.dart"

# 📂 إنشاء المجلدات إذا لم تكن موجودة
mkdir -p lib/helpers

# 📝 التحقق من وجود الملف، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$FILE_PATH" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new network_info.dart...${NC}"
  cat <<EOT > "$FILE_PATH"
import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/helpers/localization/language_constrants.dart';

class NetworkInfo {
  final Connectivity connectivity;
  NetworkInfo(this.connectivity);

  Future<bool> get isConnected async {
    ConnectivityResult result = (await connectivity.checkConnectivity()) as ConnectivityResult;
    return result != ConnectivityResult.none;
  }

  void checkConnectivity(BuildContext context) {
    bool firstTime = true;
    connectivity.onConnectivityChanged.listen((ConnectivityResult result) async {
      if (!firstTime) {
        bool isNotConnected = result == ConnectivityResult.none ? true : !(await _updateConnectivityStatus());

        if (!isNotConnected) {
          ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
        }
        ScaffoldMessenger.of(Get.context!).showSnackBar(SnackBar(
          backgroundColor: isNotConnected ? Colors.red : Colors.green,
          duration: Duration(seconds: isNotConnected ? 6 : 3),
          content: Text(
            isNotConnected ? getTranslated('no_connection', Get.context!)! : getTranslated('connected', Get.context!)!,
            textAlign: TextAlign.center,
          ),
        ));
      }
      firstTime = false;
    } as void Function(List<ConnectivityResult> event)?);
  }

  static Future<bool> _updateConnectivityStatus() async {
    try {
      final List<InternetAddress> result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
EOT
  echo -e "${GREEN}✅ File $FILE_PATH created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $FILE_PATH already exists! Proceeding with updates...${NC}"
fi


echo -e "${GREEN}✅ network_info.dart has been updated successfully!${NC}"
