import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';

abstract class BookingRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();

  Future<ApiResponse> getOneReservationBoat(id);

  Future<ApiResponse> getReservationRepo(status);

  Future<ApiResponse> getCompanyReservationRepo();

  Future<ApiResponse> rateBoat(id, data);

  Future<ApiResponse> changeReservationStatus({
    required int id,
    required String status,
    String? reason,
  });
}
