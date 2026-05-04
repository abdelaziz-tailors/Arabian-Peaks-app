import 'dart:io';

import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'auth_repo_interface.dart';

 class AuthRepository implements AuthRepositoryInterface {
  final DioClient? dioClient;
  final SharedPreferences? sharedPreferences;

  AuthRepository({this.sharedPreferences, required this.dioClient});
  @override
  Future<void> saveUserToken(String token) async {
    dioClient!.updateHeader(token);
    try {
      await sharedPreferences!.setString(AppConstants.userLoginToken, token);
    } catch (e) {
      rethrow;
    }
  }
  @override
  String? getUserToken() {
    return sharedPreferences!.getString(AppConstants.userLoginToken);
  }

  @override
  Future<ApiResponse> getData() async {
    try {
      Response response = await dioClient!.get('supervisor/getAuthCategory');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> getCountry() async {
    try {
      Response response = await dioClient!.get(AppConstants.kCountryURL);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> deleteAccount() async {
    try {
      Response response = await dioClient!.delete(AppConstants.kDeleteAccountURL,
      queryParameters: {
        "token": "${prefs!.getString('token')}"
      }
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> logout() async {
    try {
      Response response = await dioClient!.post(AppConstants.kLogoutURL);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> login(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(AppConstants.kLoginURL,
      queryParameters: queryParameters
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> signUp(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(AppConstants.kRegisterURL,
      queryParameters: queryParameters
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> forgetPassword(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(
        AppConstants.kForgetPasswordURL, // Define this URL in your `AppURL`
        data: queryParameters,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> updatePassword(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(
        AppConstants.kUpdatePasswordURL, // Define this URL in your `AppURL`
        data: queryParameters,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> otp(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(
        AppConstants.kVerifyOtpURL, // Define this URL in your `AppURL`
        queryParameters: queryParameters,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> verifyEmail(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(
        AppConstants.kVerifyEmailURL,
        queryParameters: queryParameters,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> updateToken() async {
    try {
      String? deviceToken = await _getDeviceToken();
      Response response = await dioClient!.post(
        AppConstants.tokenUri,
        data: { "fcm_token": deviceToken},
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  Future<String?> _getDeviceToken() async {
    String? deviceToken;
    if(Platform.isIOS) {
      deviceToken = await FirebaseMessaging.instance.getAPNSToken();
    }else {
      deviceToken = await FirebaseMessaging.instance.getToken();
    }

    if (deviceToken != null) {
      if (kDebugMode) {
        print('--------Device Token---------- $deviceToken');
      }
    }
    return deviceToken;
  }
  @override
  Future add(value) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future get(String id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset = 1}) {
    // TODO: implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}