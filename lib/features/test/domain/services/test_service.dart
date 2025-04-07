import 'test_service_interface.dart';
import '../domain/test_repo_interface.dart';
import '../../../../data/models/api_response.dart';

class TestService implements TestServiceInterface {
  final TestRepositoryInterface repository;

  TestService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
}
