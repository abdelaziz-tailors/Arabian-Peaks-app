import '../../../../core/data/models/api_response.dart';
import '../domain/boat_details_repo_interface.dart';
import 'boat_details_service_interface.dart';

class BoatDetailsService implements BoatDetailsServiceInterface {
   BoatDetailsRepositoryInterface repository;

  BoatDetailsService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> fetchBoatDetails(id) async {
    return repository.fetchBoatDetails(id);
  }
}
