import '../../../../data/models/api_response.dart';

abstract class SearchServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> searchBoats(Map<String, dynamic>? queryParameters);

}
