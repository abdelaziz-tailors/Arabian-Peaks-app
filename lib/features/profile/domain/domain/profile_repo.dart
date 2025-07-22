import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../data/datasource/remote/dio/dio_client.dart';
import '../../../../data/datasource/remote/exception/api_error_handler.dart';
import '../../../../data/models/api_response.dart';
import 'profile_repo_interface.dart';

class ProfileRepository implements ProfileRepositoryInterface {
  final DioClient? dioClient;
  ProfileRepository({required this.dioClient});

  @override
    Future<ApiResponse> fetchData() async {
      try {
        Response response = await dioClient!.get('');
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
  @override
  Future<void> saveUserToken(String token) async {
    dioClient!.updateHeader(token, null);
    try {
      await prefs!.setString(AppConstants.userLoginToken, token);
    } catch (e) {
      rethrow;
    }
  }
  @override
  Future<ApiResponse> changePassword(Map<String, dynamic>? queryParameters) async {
    try {
      Response response = await dioClient!.post(AppConstants.kChangePasswordURL,queryParameters: queryParameters);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
    @override
  Future<ApiResponse> aboutUs() async {
      try {
        Response response = await dioClient!.get(AppConstants.kAboutUsURL);
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
  @override
  Future<ApiResponse> termsAndConditions() async {
      try {
        Response response = await dioClient!.get(AppConstants.kTerms);
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
  @override
  Future<ApiResponse> contactUsSendMessage(data) async {
      try {
        Response response = await dioClient!.post(AppConstants.kContactUsURL,data: data);
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
  @override
  Future<ApiResponse> myProfileUserRepo() async {
    try {
      Response response = await dioClient!.get(
        AppConstants.kMyProfileURL,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

 @override
  Future<ApiResponse> checkAccountVerification() async {
    try {
      Response response = await dioClient!.get(
        AppConstants.kSettings,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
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
