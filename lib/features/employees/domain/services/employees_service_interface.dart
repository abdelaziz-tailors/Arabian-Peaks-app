import '../../../../core/data/models/api_response.dart';

abstract class EmployeesServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getEmployeeInDepartment(departmentId);
  Future<ApiResponse> deleteEmployee(employeeId,departmentId);
  Future<ApiResponse> updateEmployees(employeeId,departmentId);
  Future<ApiResponse> addNewEmployees(id);
}
