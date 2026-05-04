import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';

abstract class DepartmentRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> addNewDepartment(data);
  Future<ApiResponse> updateDepartment(id,data);
  Future<ApiResponse> allDepartment();
  Future<ApiResponse> getDepartment(id);
  Future<ApiResponse> deleteDepartment(id);
}
