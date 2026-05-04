
import '../../../../core/data/models/api_response.dart';
import '../domain/auth_repo_interface.dart';
import 'auth_service_interface.dart';

class AuthServices implements AuthServicesInterface {
  AuthRepositoryInterface  authRepositoryInterface;
  AuthServices({required this.authRepositoryInterface});

  @override
  String? getUserToken() {
    return authRepositoryInterface.getUserToken();
  }
  @override
  Future<void> saveUserToken(String token) {
    return authRepositoryInterface.saveUserToken(token);
  }
  @override
  Future<ApiResponse> getData() {
    return authRepositoryInterface.getData();
  }
  @override
  Future<ApiResponse> deleteAccount() {
    return authRepositoryInterface.deleteAccount();
  }
  @override
  Future<ApiResponse> getCountry() {
    return authRepositoryInterface.getCountry();
  }
  @override
  Future<ApiResponse> logout() {
    return authRepositoryInterface.logout();
  }
  @override
  Future<ApiResponse> login(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.login(queryParameters);
  }
  @override
  Future<ApiResponse> signUp(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.signUp(queryParameters);
  }
  @override
  Future<ApiResponse> forgetPassword(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.forgetPassword(queryParameters);
  }
  @override
  Future<ApiResponse> updatePassword(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.updatePassword(queryParameters);
  }
  @override
  Future<ApiResponse> otp(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.otp(queryParameters);
  }
  @override
  Future<ApiResponse> verifyEmail(Map<String, dynamic>? queryParameters) {
    return authRepositoryInterface.verifyEmail(queryParameters);
  }
  @override
  Future updateToken() async{
    ApiResponse apiResponse = await authRepositoryInterface.updateToken();
    if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
      return apiResponse;
    } else {
      // ApiChecker.checkApi(apiResponse);
    }
  }
}