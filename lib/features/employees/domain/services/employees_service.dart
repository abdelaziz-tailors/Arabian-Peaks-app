import 'employees_service_interface.dart';
import '../domain/employees_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class EmployeesService implements EmployeesServiceInterface {
  final EmployeesRepositoryInterface repository;

  EmployeesService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }

  @override
  Future<ApiResponse> addNewEmployees(id) {
    return repository.addNewEmployees(id);
  }

  @override
  Future<ApiResponse> deleteEmployee(employeeId, departmentId) {
    return repository.deleteEmployee(employeeId, departmentId);
  }

  @override
  Future<ApiResponse> getEmployeeInDepartment(departmentId) {
    return repository.getEmployeeInDepartment(departmentId);
  }

  @override
  Future<ApiResponse> updateEmployees(employeeId, departmentId) {
    return repository.updateEmployees(employeeId, departmentId);
  }
}
