import 'dart:developer';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:flutter/material.dart';

import '../../core/data/models/api_response.dart';
import '../../core/data/models/error_response.dart';
import '../../app/main.dart';
import '../../core/shared/widgets/show_custom_snakbar_widget.dart';

class ApiChecker {
  static void checkApi(ApiResponse apiResponse) {
    if(apiResponse.error == "unauthorized.") {
      Navigator.pushAndRemoveUntil(Get.context!, MaterialPageRoute(builder: (context) =>  LoginScreen()), (route) => false );
      // Provider.of<AuthController>(Get.context!,listen: false).clearSharedData();
    }else if(apiResponse.response?.statusCode == 500){
      showCustomSnackBar(Get.context!.strings.connection_time_out, Get.context!);
    }else {
      log("==ff=>${apiResponse.error}");
      String? errorMessage = apiResponse.error.toString();
      if (apiResponse.error is String) {
        errorMessage = apiResponse.error.toString();
      } else {
        ErrorResponse errorResponse = ErrorResponse.fromJson(apiResponse.error);
        log(errorResponse.toString());
        //errorMessage = errorResponse.errors?[0].message;
      }
      showCustomSnackBar(errorMessage,isError: true, Get.context!);
    }
  }
}