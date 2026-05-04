
import '../../../../core/data/models/api_response.dart';
import '../domain/home_repo_interface.dart';
import 'home_service_interface.dart';

class HomeServices implements HomeServicesInterface {
  HomeRepositoryInterface homeRepositoryInterface;
  HomeServices({required this.homeRepositoryInterface});

  @override
  Future<ApiResponse> getData() {
    return homeRepositoryInterface.getData();
  }
}