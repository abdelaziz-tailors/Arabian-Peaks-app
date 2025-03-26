import '../../../../data/models/api_response.dart';

abstract class HomeServicesInterface {
  Future<ApiResponse> getData();
}
