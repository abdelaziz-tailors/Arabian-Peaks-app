import 'package:arabian_peaks_app/interfaces/repo_interface.dart';

import '../../../../data/models/api_response.dart';

abstract class BookingRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getOneReservationBoat(id);
  Future<ApiResponse> getReservationRepo(status);
  Future<ApiResponse> rateBoat(id,data);

}
