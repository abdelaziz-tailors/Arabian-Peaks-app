import '../../../../core/data/models/api_response.dart';

abstract class PassengerServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getPassengers();
  Future<ApiResponse> deletePassenger(id);
}
