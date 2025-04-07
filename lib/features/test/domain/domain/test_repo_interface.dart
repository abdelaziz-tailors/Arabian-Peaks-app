import '../../../../data/models/api_response.dart';

abstract class TestRepositoryInterface {
  Future<ApiResponse> fetchData();
}
