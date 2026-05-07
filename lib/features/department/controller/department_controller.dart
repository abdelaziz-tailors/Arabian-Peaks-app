import 'package:arabian_peaks_app/core/helpers/utils/api_checker.dart';
import 'package:flutter/material.dart';
import '../../../core/data/models/api_response.dart';
import '../../../core/helpers/utils/toast_helper.dart';
import '../domain/domain/department_repo_interface.dart';
import '../domain/models/all_department_model.dart';
import '../domain/models/get_departments_model.dart';

class DepartmentController with ChangeNotifier {
  final DepartmentRepositoryInterface repositoryInterface;

  DepartmentController({required this.repositoryInterface});

  TextEditingController departmentNameController = TextEditingController();
  TextEditingController departmentDescriptionController =
      TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isDepartmentLoading = false;
  bool get isDepartmentLoading => _isDepartmentLoading;
  String? userAddDepartments;

  GetDepartmentsModel? _getDepartmentsModel;
  GetDepartmentsModel? get getDepartmentsModel => _getDepartmentsModel;
  AllDepartmentsModel? _allDepartmentsModel;
  AllDepartmentsModel? get allDepartmentsModel => _allDepartmentsModel;

  Future<ApiResponse> allDepartment(BuildContext context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.allDepartment();
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        _allDepartmentsModel = AllDepartmentsModel.fromJson(
          responseModel.response!.data,
        );
      } else {
        _isLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();

    return responseModel;
  }

  Future<ApiResponse> getDepartment(
    BuildContext context, {
    required departmentID,
  }) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.getDepartment(
      departmentID,
    );
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        _getDepartmentsModel = GetDepartmentsModel.fromJson(
          responseModel.response!.data,
        );
      } else {
        _isLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> deleteDepartment(
    BuildContext context, {
    required departmentID,
  }) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.deleteDepartment(
      departmentID,
    );
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        if (responseModel.response!.data['status'] == 200 && context.mounted) {
          ToastHelper.showSuccess(responseModel.response?.data['message']);
          allDepartment(context);
          Navigator.pop(context);
        }
      } else {
        _isLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> addNewDepartment(BuildContext context) async {
    _isDepartmentLoading = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.addNewDepartment({
      'name': departmentNameController.text,
      'description': departmentDescriptionController.text,
    });
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isDepartmentLoading = false;
        if (responseModel.response!.data['status'] == 200) {
          departmentDescriptionController.clear();
          departmentNameController.clear();
          userAddDepartments = '${responseModel.response?.data['status']}';
          ToastHelper.showSuccess(responseModel.response?.data['message']);
          if (context.mounted) {
            allDepartment(context);
            Navigator.pop(context);
          }
        } else {
          _isDepartmentLoading = false;
          ToastHelper.showWarning(responseModel.response?.data['message']);
        }
      } else {
        _isDepartmentLoading = false;
        ToastHelper.showError(responseModel.response?.data['message']);
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isDepartmentLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> updateDepartment(
    BuildContext context, {
    required id,
  }) async {
    _isDepartmentLoading = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.updateDepartment(id, {
      'name': departmentNameController.text,
      'description': departmentDescriptionController.text,
    });
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isDepartmentLoading = false;
        if (responseModel.response!.data['status'] == 200) {
          userAddDepartments = '${responseModel.response?.data['status']}';
          ToastHelper.showSuccess(responseModel.response?.data['message']);
          if (context.mounted) {
            allDepartment(context);
            getDepartment(context, departmentID: id);
            Navigator.pop(context);
          }
        } else {
          _isDepartmentLoading = false;
        }
      } else {
        _isDepartmentLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isDepartmentLoading = false;
    notifyListeners();
    return responseModel;
  }
}
