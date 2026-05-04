
import '../../../../core/data/models/api_response.dart';
import '../../../../core/interfaces/repo_interface.dart';

abstract class HomeRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> getData();
}