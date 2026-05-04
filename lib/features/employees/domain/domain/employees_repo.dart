import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'employees_repo_interface.dart';

class EmployeesRepository implements EmployeesRepositoryInterface {
  final DioClient? dioClient;
  EmployeesRepository({required this.dioClient});

  @override
    Future<ApiResponse> fetchData() async {
      try {
        Response response = await dioClient!.get('');
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }



  @override
  Future<ApiResponse> addNewEmployees(id) async {
    try {
      Response response = await dioClient!.get('');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }



  @override
  Future<ApiResponse> deleteEmployee(employeeId, departmentId) async{
    try {
      Response response = await dioClient!.delete('${AppConstants.kEmployeesURL}/$employeeId');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }



  @override
  Future<ApiResponse> getEmployeeInDepartment(departmentId)async {
    try {
      Response response = await dioClient!.get('${AppConstants.kDepartmentURL}/$departmentId/${AppConstants.kEmployeesV1URL}');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }



  @override
  Future<ApiResponse> updateEmployees(employeeId, departmentId) async {
    try {
      Response response = await dioClient!.get('');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future add(value) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future get(String id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset = 1}) {
    // TODO: implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}
