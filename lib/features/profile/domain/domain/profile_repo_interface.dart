import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';

abstract class ProfileRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> myProfileUserRepo();
  Future<ApiResponse> checkAccountVerification();
  Future<ApiResponse> aboutUs();
  Future<ApiResponse> termsAndConditions();
  Future<ApiResponse> contactUsSendMessage(data);
  Future<ApiResponse> changePassword(Map<String, dynamic>? queryParameters);
  Future<void> saveUserToken(String token);

}
