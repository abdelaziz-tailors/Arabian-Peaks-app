import '../../../../core/data/models/api_response.dart';

abstract class ReserveServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> fetchRegions(id);
  Future<ApiResponse> createReservation(data);
  Future<ApiResponse> updateReservation(data,reservationId);
}
