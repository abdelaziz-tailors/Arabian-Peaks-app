import '../../../../data/models/api_response.dart';
import '../../../../interfaces/repo_interface.dart';



abstract class SearchRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> searchBoats(Map<String, dynamic>? queryParameters);
}
