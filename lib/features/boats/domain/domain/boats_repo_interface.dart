import '../../../../data/models/api_response.dart';
import '../../../../interfaces/repo_interface.dart';

abstract class BoatsRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getAllBoats();
  Future<ApiResponse> getBestBoats();
  Future<ApiResponse> getRecommendedBoats();
}
