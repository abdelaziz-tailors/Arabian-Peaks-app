import 'dart:io';
import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/fixed_variables.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_alice/alice.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart' show PrettyDioLogger;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../utils/app_constants.dart';
import 'logging_interceptor.dart';

class DioClient {
  final String baseUrl;
  final LoggingInterceptor loggingInterceptor;
  final SharedPreferences sharedPreferences;

  Dio? dio;
  String? token;
  String? countryCode;

  DioClient(
    this.baseUrl,
    Dio? dioCache, {
    required this.loggingInterceptor,
    required this.sharedPreferences,
  }) {
    token = sharedPreferences.getString(AppConstants.userLoginToken);
    countryCode =
        sharedPreferences.getString(AppConstants.countryCode) ??
        AppConstants.languages[0].countryCode;

    dio = dioCache ?? Dio();
    dio
      ?..options.baseUrl = baseUrl
      ..options.connectTimeout = const Duration(seconds: 60)
      ..options.receiveTimeout = const Duration(seconds: 60)
      ..options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        AppConstants.dioLang:
            countryCode == 'US' ? 'en' : countryCode!.toLowerCase(),
      };
    final alice = Alice(navigatorKey: navigatorKey);
    dio!.interceptors.add(
      PrettyDioLogger(requestHeader: true, requestBody: true),
    );
    if (!FixedVariables.isProduction && !kDebugMode) {
      dio!.interceptors.add(alice.getDioInterceptor());
    }
  }

  void updateHeader(String? token, String? countryCode) {
    token = token ?? this.token;
    countryCode =
        countryCode == null
            ? this.countryCode == 'US'
                ? 'en'
                : this.countryCode!.toLowerCase()
            : countryCode == 'US'
            ? 'en'
            : countryCode.toLowerCase();
    this.token = token;
    this.countryCode = countryCode;
    dio!.options.headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
      AppConstants.dioLang: countryCode,
    };
  }

  Future<Response> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
  }) async {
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

  Future<Response> post(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio!.post(uri, data: data, queryParameters: queryParameters);
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> put(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio!.put(uri, data: data, queryParameters: queryParameters);
    } on FormatException {
      throw const FormatException("Unable to process the data");
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> delete(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio!.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
      );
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
