import 'profile_service_interface.dart';
import '../domain/profile_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class ProfileService implements ProfileServiceInterface {
  final ProfileRepositoryInterface repository;

  ProfileService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> myProfileUserRepo() async {
    return repository.myProfileUserRepo();
  }
  @override
  Future<ApiResponse> aboutUs() async {
    return repository.aboutUs();
  }
  @override
  Future<ApiResponse> termsAndConditions() async {
    return repository.termsAndConditions();
  }
  @override
  Future<ApiResponse> contactUsSendMessage(data) async {
    return repository.contactUsSendMessage(data);
  }

  @override
  Future<ApiResponse> changePassword(Map<String, dynamic>? queryParameters) {
    return repository.contactUsSendMessage(queryParameters);
  }
  @override
  Future<void> saveUserToken(String token) {
    return repository.saveUserToken(token);
  }
}
