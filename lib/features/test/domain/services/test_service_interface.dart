import '../../../../data/models/api_response.dart';

abstract class TestServiceInterface {
  Future<ApiResponse> fetchData();
}
