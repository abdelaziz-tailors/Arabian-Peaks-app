import 'dart:developer';

import 'package:arabian_peaks_app/features/auth/screens/auth_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../main.dart';
import '../../../models/error_response.dart';

class ApiErrorHandler {
  static dynamic getMessage(error) {
    dynamic errorDescription = "Unexpected error occurred";

    if (error is DioException) {
      log("⚠️ DioException Detected: ${error.toString()}");

      switch (error.type) {
        case DioExceptionType.connectionError:
          log("⚠️ مشكلة في الاتصال: ${error.message}");
          errorDescription = "لا يوجد اتصال بالإنترنت.";
          break;

        case DioExceptionType.connectionTimeout:
          errorDescription = "⏳ انتهت مهلة الاتصال بالسيرفر.";
          break;

        case DioExceptionType.receiveTimeout:
          errorDescription = "⏳ انتهت مهلة استقبال البيانات.";
          break;

        case DioExceptionType.sendTimeout:
          errorDescription = "⏳ انتهت مهلة إرسال البيانات.";
          break;

        case DioExceptionType.badResponse:
          log("📌 خطأ في الاستجابة: ${error.response?.data}");

          if (error.response != null && error.response?.data is Map<String, dynamic>) {
            final responseData = error.response?.data;
            final message = responseData?['message'];
            if (message != null) {
              errorDescription = responseData?['message'];
            } else if (responseData?['message'] != null) {
              ErrorResponse errorResponse = ErrorResponse.fromJson(responseData);
              errorDescription = errorResponse.errors?.username?.first ?? "حدث خطأ غير متوقع";
            } else {
              errorDescription = "❌ خطأ في الطلب - كود الحالة: ${error.response?.statusCode}";
            }
            if (error.response?.statusCode == 404){
              Navigator.pushAndRemoveUntil( Get.context!, MaterialPageRoute(builder: (context) => const AuthScreen()), (route) => false, );
            }
          } else {
            errorDescription = "❌ خطأ غير معروف في الاستجابة.";
          }
          break;

        case DioExceptionType.unknown:
          errorDescription = "❌ حدث خطأ غير معروف أثناء الاتصال.";
          break;

        default:
          errorDescription = "⚠️ خطأ غير معروف: ${error.message}";
          break;
      }
    } else {
      log("⚠️ خطأ غير متوقع: ${error.toString()}");
    }

    return errorDescription;
  }
}
