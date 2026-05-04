import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'department_repo_interface.dart';

class DepartmentRepository implements DepartmentRepositoryInterface {
  final DioClient? dioClient;
  DepartmentRepository({required this.dioClient});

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
  Future<ApiResponse> allDepartment() async {
      try {
        Response response = await dioClient!.get(AppConstants.kAllDepartment);
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
  @override
  Future<ApiResponse> getDepartment(id) async {
    try {
      Response response = await dioClient!.get(
        '${AppConstants.kDepartmentURL}/$id',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
  @override
  Future<ApiResponse> deleteDepartment(id) async {
    try {
      Response response = await dioClient!.delete(
        '${AppConstants.kDepartmentURL}/$id',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }


  @override
  Future<ApiResponse> addNewDepartment(data) async {
    try {
      Response response = await dioClient!.post(AppConstants.kDepartmentURL, data: data);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> updateDepartment(id,data) async {
    try {
      Response response = await dioClient!.put(
          '${AppConstants.kDepartmentURL}/$id', data:data);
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
