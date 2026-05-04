import '../../../../core/data/models/api_response.dart';

abstract class ProfileServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> myProfileUserRepo();
  Future<ApiResponse> aboutUs();
  Future<ApiResponse> termsAndConditions();
  Future<ApiResponse> contactUsSendMessage(data);
  Future<ApiResponse> changePassword(Map<String, dynamic>? queryParameters);
  Future<void> saveUserToken(String token);

}
