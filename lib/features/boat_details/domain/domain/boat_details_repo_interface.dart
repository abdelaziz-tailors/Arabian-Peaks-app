import '../../../../core/data/models/api_response.dart';

abstract class BoatDetailsRepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> fetchBoatDetails(id);
}
