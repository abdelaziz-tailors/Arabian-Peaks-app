import 'booking_service_interface.dart';
import '../domain/booking_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class BookingService implements BookingServiceInterface {
  final BookingRepositoryInterface repository;

  BookingService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> getReservationRepo(status) async {
    return repository.getReservationRepo(status);
  }
  @override
  Future<ApiResponse> getOneReservationBoat(id) async {
    return repository.getOneReservationBoat(id);
  }
  @override
  Future<ApiResponse> rateBoat(id,data) async {
    return repository.rateBoat(id,data);
  }
}
