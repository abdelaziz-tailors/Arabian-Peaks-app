import 'dart:developer';

import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../localization/language_constrants.dart';
import '../../../../main.dart';
import '../../../../shared/widgets/show_custom_snakbar_widget.dart';
import '../../../models/error_response.dart';

class ApiErrorHandler {
  static dynamic getMessage(error) {
    dynamic errorDescription = "Unexpected error occurred";

    if (error is DioException) {
      log("⚠️ DioException Detected: ${error.toString()}");

      switch (error.type) {
        case DioExceptionType.connectionError:
          log("⚠️ مشكلة في الاتصال: ${error.message}");
          errorDescription = showCustomSnackBar(getTranslated('no_internet_connection', Get.context!),isError: true, Get.context!);
          break;

        case DioExceptionType.connectionTimeout:
          errorDescription = showCustomSnackBar(getTranslated('connection_time_out', Get.context!),isError: true, Get.context!);
          break;

        case DioExceptionType.receiveTimeout:
          errorDescription = showCustomSnackBar(getTranslated('receive_timeout', Get.context!),isError: true, Get.context!);
          break;

        case DioExceptionType.sendTimeout:
          errorDescription = showCustomSnackBar(getTranslated('send_timeout', Get.context!),isError: true, Get.context!);
          break;

        case DioExceptionType.badResponse:
          log("📌 خطأ في الاستجابة: ${error.response?.data}");
          if(error.response?.statusCode == 401){
            Navigator.pushAndRemoveUntil( Get.context!, MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false, );
          }
          if (error.response != null && error.response?.data is Map<String, dynamic>) {
            final responseData = error.response?.data;
            final message = responseData?['message'];
            if (message != null) {
              errorDescription = responseData?['message'];
            } else if (responseData?['message'] != null) {
              ErrorResponse errorResponse = ErrorResponse.fromJson(responseData);
              errorDescription = errorResponse.errors?.username?.first ?? "حدث خطأ غير متوقع";
            } else {
              errorDescription = showCustomSnackBar(getTranslated('request_error_status_code', Get.context!),isError: true, Get.context!);
            }
            if (error.response?.statusCode == 404){
              Navigator.pushAndRemoveUntil( Get.context!, MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false, );
            }
          } else {
            errorDescription = showCustomSnackBar(getTranslated('unknown_response_error', Get.context!),isError: true, Get.context!);
          }
          break;

        case DioExceptionType.unknown:
          errorDescription = showCustomSnackBar(getTranslated('unknown_connection_error', Get.context!),isError: true, Get.context!);
          break;

        default:
          errorDescription = showCustomSnackBar(getTranslated('unknown_error', Get.context!),isError: true, Get.context!);
          break;
      }
    } else {
      log("⚠️ خطأ غير متوقع: ${error.toString()}");
    }

    return errorDescription;
  }
}
