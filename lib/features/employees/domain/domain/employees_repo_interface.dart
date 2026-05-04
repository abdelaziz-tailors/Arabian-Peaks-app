import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';

abstract class EmployeesRepositoryInterface implements RepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getEmployeeInDepartment(departmentId);
  Future<ApiResponse> deleteEmployee(employeeId,departmentId);
  Future<ApiResponse> updateEmployees(employeeId,departmentId);
  Future<ApiResponse> addNewEmployees(id);
}
