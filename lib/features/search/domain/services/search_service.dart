import 'search_service_interface.dart';
import '../domain/search_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class SearchService implements SearchServiceInterface {
   SearchRepositoryInterface repository;

  SearchService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> searchBoats(Map<String, dynamic>? queryParameters) async {
    return repository.searchBoats(queryParameters);
  }

}
