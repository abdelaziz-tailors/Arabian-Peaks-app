import '../repo/reserve_repo_interface.dart';
import 'reserve_service_interface.dart';
import '../../../../core/data/models/api_response.dart';

class ReserveService implements ReserveServiceInterface {
  final ReserveRepositoryInterface repository;

  ReserveService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }

  @override
  Future<ApiResponse> fetchRegions(id) async {
    return repository.fetchRegions(id);
  }

  @override
  Future<ApiResponse> createReservation(data) async {
    return repository.createReservation(data);
  }

  @override
  Future<ApiResponse> updateReservation(data,reservationId) async {
    return repository.updateReservation(data,reservationId);
  }
}
