import '../../../../core/data/models/api_response.dart';

abstract class DepartmentServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> addNewDepartment(data);
  Future<ApiResponse> updateDepartment(id,data);
  Future<ApiResponse> allDepartment();
  Future<ApiResponse> getDepartment(id);
  Future<ApiResponse> deleteDepartment(id);
}
