import 'package:arabian_peaks_app/interfaces/repo_interface.dart';
import '../../../../data/models/api_response.dart';

abstract class ReserveRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> fetchRegions(id);
  Future<ApiResponse> createReservation(data);
  Future<ApiResponse> updateReservation(data,reservationId);
}
