
import '../../../../data/models/api_response.dart';
import '../../../../interfaces/repo_interface.dart';

abstract class HomeRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> getData();
}