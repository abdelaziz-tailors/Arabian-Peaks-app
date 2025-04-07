import '../../../../data/models/api_response.dart';

abstract class BoatDetailsServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> fetchBoatDetails(id);
}
