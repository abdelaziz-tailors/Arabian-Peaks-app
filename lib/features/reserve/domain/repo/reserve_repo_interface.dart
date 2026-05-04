import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

abstract class ReserveRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> fetchRegions(id);
  Future<ApiResponse> createReservation(data);
  Future<ApiResponse> updateReservation(data,reservationId);
}
