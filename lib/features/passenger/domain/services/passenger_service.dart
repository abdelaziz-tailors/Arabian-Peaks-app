import 'passenger_service_interface.dart';
import '../domain/passenger_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class PassengerService implements PassengerServiceInterface {
  final PassengerRepositoryInterface repository;

  PassengerService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> getPassengers() async {
    return repository.getPassengers();
  }
  @override
  Future<ApiResponse> deletePassenger(id) async {
    return repository.deletePassenger(id);
  }
}
