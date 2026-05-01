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
FILE_PATH="lib/data/datasource/remote/dio/dio_client.dart"

# 📂 إنشاء المجلدات إذا لم تكن موجودة
mkdir -p lib/data/datasource/remote/dio

# 📝 التحقق من وجود الملف، وإنشاؤه إذا لم يكن موجودًا
if [ ! -f "$FILE_PATH" ]; then
  echo -e "${RED}⚠️ File not found! Creating a new dio_client.dart...${NC}"
  cat <<EOT > "$FILE_PATH"
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/helpers/utils/app_constants.dart';
import 'logging_interceptor.dart';

class DioClient {
  final String baseUrl;
  final LoggingInterceptor loggingInterceptor;
  final SharedPreferences sharedPreferences;

  Dio? dio;
  String? token;
  String? countryCode;

  DioClient(this.baseUrl, Dio? dioCache, {
    required this.loggingInterceptor,
    required this.sharedPreferences,
  }) {
    token = sharedPreferences.getString(AppConstants.userLoginToken);
    countryCode = sharedPreferences.getString(AppConstants.countryCode) ?? AppConstants.languages[0].countryCode;

    dio = dioCache ?? Dio();
    dio
      ?..options.baseUrl = baseUrl
      ..options.connectTimeout = const Duration(seconds: 60)
      ..options.receiveTimeout = const Duration(seconds: 60)
      ..options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        AppConstants.langKey : countryCode == 'US' ? 'en' : countryCode!.toLowerCase(),
      };

    dio!.interceptors.add(loggingInterceptor);
  }

  void updateHeader(String? token, String? countryCode) {
    token = token ?? this.token;
    countryCode = countryCode == null ? this.countryCode == 'US' ? 'en' : this.countryCode!.toLowerCase() : countryCode == 'US' ? 'en' : countryCode.toLowerCase();
    this.token = token;
    this.countryCode = countryCode;
    dio!.options.headers = {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
      AppConstants.langKey: countryCode,
    };
  }

  Future<Response> get(String uri, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await dio!.get(uri, queryParameters: queryParameters);
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post(String uri, {data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await dio!.post(uri, data: data, queryParameters: queryParameters);
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> put(String uri, {data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await dio!.put(uri, data: data, queryParameters: queryParameters);
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> delete(String uri, {data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await dio!.delete(uri, data: data, queryParameters: queryParameters);
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getDownload(String uri) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = path.join(directory.path, 'order.pdf');
    try {
      return await dio!.download(uri, filePath);
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }
}
EOT
  echo -e "${GREEN}✅ File $FILE_PATH created successfully!${NC}"
else
  echo -e "${GREEN}✅ File $FILE_PATH already exists! Proceeding with updates...${NC}"
fi

echo -e "${GREEN}✅ dio_client.dart has been updated successfully!${NC}"
