import '../../../../core/data/models/api_response.dart';

abstract class BookingServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getOneReservationBoat(id);
  Future<ApiResponse> getReservationRepo(status);
  Future<ApiResponse> rateBoat(id,data);
}
