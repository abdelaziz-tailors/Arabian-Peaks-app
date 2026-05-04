
import '../../../../core/data/models/api_response.dart';
import '../../../../core/interfaces/repo_interface.dart';

abstract class AuthRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> getData();
  String? getUserToken();
  Future<void> saveUserToken(String token);
  Future<ApiResponse> updateToken();
  Future<ApiResponse> deleteAccount();
  Future<ApiResponse> getCountry();
  Future<ApiResponse> logout();
  Future<ApiResponse> login(Map<String, dynamic>? queryParameters);
  Future<ApiResponse> signUp(Map<String, dynamic>? queryParameters);
  Future<ApiResponse> forgetPassword(Map<String, dynamic>? queryParameters);
  Future<ApiResponse> updatePassword(Map<String, dynamic>? queryParameters);
  Future<ApiResponse> otp(Map<String, dynamic>? queryParameters);
  Future<ApiResponse> verifyEmail(Map<String, dynamic>? queryParameters);
}