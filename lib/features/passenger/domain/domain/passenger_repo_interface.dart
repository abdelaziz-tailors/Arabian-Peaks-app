import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';

abstract class PassengerRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getPassengers();
  Future<ApiResponse> deletePassenger(id);
}
