import 'department_service_interface.dart';
import '../domain/department_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class DepartmentService implements DepartmentServiceInterface {
  final DepartmentRepositoryInterface repository;

  DepartmentService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> addNewDepartment(data) async {
    return repository.addNewDepartment(data);
  }
  @override
  Future<ApiResponse> updateDepartment(id,data) async {
    return repository.updateDepartment(id,data);
  }
  @override
  Future<ApiResponse> allDepartment() async {
    return repository.allDepartment();
  }

  @override
  Future<ApiResponse> getDepartment(id) async {
    return repository.getDepartment(id);
  }

  @override
  Future<ApiResponse> deleteDepartment(id) async {
    return repository.deleteDepartment(id);
  }
}
