import 'package:arabian_peaks_app/interfaces/repo_interface.dart';

import '../../../../data/models/api_response.dart';

abstract class ProfileRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> myProfileUserRepo();
  Future<ApiResponse> aboutUs();
  Future<ApiResponse> termsAndConditions();
  Future<ApiResponse> contactUsSendMessage(data);
}
