import 'boats_service_interface.dart';
import '../domain/boats_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class BoatsService implements BoatsServiceInterface {
   BoatsRepositoryInterface boatsRepositoryInterface;

  BoatsService({required this.boatsRepositoryInterface});

  @override
  Future<ApiResponse> fetchData() async {
    return boatsRepositoryInterface.fetchData();
  }

  @override
  Future<ApiResponse> getAllBoats() async {
    return boatsRepositoryInterface.getAllBoats();
  }

  @override
  Future<ApiResponse> getBestBoats() async {
    return boatsRepositoryInterface.getBestBoats();
  }
  @override
  Future<ApiResponse> getRecommendedBoats() async {
    return boatsRepositoryInterface.getRecommendedBoats();
  }

}
