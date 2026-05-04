import 'dart:developer';
import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/shared/widgets/show_custom_snakbar_widget.dart';
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../models/error_response.dart';

class ApiErrorHandler {
  static bool _isLoggingOut = false;

  static dynamic getMessage(dynamic error) async {
    String errorDescription = "Unexpected error occurred";

    if (error is DioException) {
      log("⚠️ DioException Detected: ${error.toString()}");

      final statusCode = error.response?.statusCode;
      log("📡 Status Code: $statusCode");

      // ✅ حالة 401: تسجيل خروج مرة واحدة فقط
      if (statusCode == 401) {
        await _handleLogoutOnce();
        return;
      }

      if (error.response != null && error.response?.data != null) {
        try {
          final data = error.response!.data;

          if (data is Map<String, dynamic>) {
            final errorResponse = ErrorResponse.fromJson(data);
            errorDescription = errorResponse.firstErrorMessage;
          } else if (data is String) {
            errorDescription = data;
          }
        } catch (e) {
          log("❌ Failed to parse error response: $e");
        }
      }

      switch (error.type) {
        case DioExceptionType.connectionError:
          errorDescription = Get.context!.strings.no_internet_connection;
          break;

        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          errorDescription = Get.context!.strings.connection_time_out;
          break;

        case DioExceptionType.badResponse:
          break;

        default:
          errorDescription = Get.context!.strings.unknown_error;
          break;
      }
    } else {
      log("⚠️ Unexpected error: ${error.toString()}");
    }

    if (Get.context != null) {
      showCustomSnackBar(errorDescription, isError: true, Get.context!);
    }

    return errorDescription;
  }

  /// ✅ تنفذ تسجيل الخروج مرة واحدة فقط
  static Future<void> _handleLogoutOnce() async {
    if (_isLoggingOut) return; // تجاهل إذا فعلاً بيتم تسجيل الخروج
    _isLoggingOut = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(AppConstants.userLoginToken);

      if (Get.context != null) {
        Navigator.pushAndRemoveUntil(
          Get.context!,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      } else {
        log("❌ context is null. Cannot navigate to LoginScreen.");
      }
    } catch (e) {
      log("❌ Error during logout: $e");
    }
  }
}
