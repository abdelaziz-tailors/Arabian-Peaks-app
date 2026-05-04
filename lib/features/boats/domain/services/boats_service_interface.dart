import '../../../../core/data/models/api_response.dart';

abstract class BoatsServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getAllBoats();
  Future<ApiResponse> getBestBoats();
  Future<ApiResponse> getRecommendedBoats();

}
