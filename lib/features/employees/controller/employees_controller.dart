import 'dart:convert';
import 'dart:io';

import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/api_checker.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/data/models/api_response.dart';
import '../../../app/main.dart';
import '../../../core/helpers/utils/toast_helper.dart';
import '../domain/domain/employees_repo_interface.dart';
import '../domain/models/employee_in_department_model.dart';
import 'package:http/http.dart' as http;

class EmployeesController with ChangeNotifier {
  final EmployeesRepositoryInterface repositoryInterface;

  EmployeesController({required this.repositoryInterface});
  // ----------------------- text controllers -------------------- //
  TextEditingController userNameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController countryIdController = TextEditingController();
  TextEditingController roleAtDepartmentController = TextEditingController();
  bool _isLoading = false;
  bool _isNewEmployee = false;
  bool _isDeleteEmployee = false;
  bool get isLoading => _isLoading;
  bool get isNewEmployee => _isNewEmployee;
  bool get isDeleteEmployee => _isDeleteEmployee;
  final ImagePicker picker = ImagePicker();
  String? imagePath;
  EmployeeInDepartmentModel? _employeeInDepartmentModel;
  EmployeeInDepartmentModel? get employeeInDepartmentModel =>
      _employeeInDepartmentModel;

  // ✅ اختيار الصورة
  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      imagePath = pickedFile.path;
      notifyListeners(); // 🔔 تحديث الواجهة
    }
  }

  Future<ApiResponse> getEmployeeInDepartment(
    BuildContext context, {
    required departmentID,
  }) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface
        .getEmployeeInDepartment(departmentID);
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _employeeInDepartmentModel = EmployeeInDepartmentModel.fromJson(
        responseModel.response?.data,
      );
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> deleteEmployee(
    BuildContext context, {
    required employeeId,
    required departmentID,
  }) async {
    _isDeleteEmployee = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.deleteEmployee(
      employeeId,
      departmentID,
    );
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isDeleteEmployee = false;
      if (responseModel.response?.data['status'] == 200 && context.mounted) {
        Navigator.pop(context);
        ToastHelper.showSuccess('${responseModel.response?.data['message']}');
        getEmployeeInDepartment(context, departmentID: departmentID);
        Provider.of<DepartmentController>(
          context,
          listen: false,
        ).getDepartment(context, departmentID: departmentID);
        Provider.of<DepartmentController>(
          context,
          listen: false,
        ).allDepartment(context);
      }
      _isDeleteEmployee = false;
    } else {
      _isDeleteEmployee = false;
      ApiChecker.checkApi(responseModel);
    }
    _isDeleteEmployee = false;
    notifyListeners();
    return responseModel;
  }

  Future<void> addNewEmployees(BuildContext context, {required id}) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}${AppConstants.kDepartmentURL}/$id/employees',
    );
    String token = '${prefs?.getString('token')}';

    _isNewEmployee = true; // ✅ تفعيل حالة التحميل
    notifyListeners();
    try {
      var request = http.MultipartRequest('POST', Uri.parse('$uri'));
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'application/json';
      request.headers['Accept'] = 'application/json';
      request.headers['lang'] = 'ar';
      // إضافة البيانات الإضافية
      request.fields['fullName'] = fullNameController.text;
      request.fields['userName'] = userNameController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;
      request.fields['password'] = passwordController.text;
      request.fields['countryId'] = countryIdController.text;
      request.fields['roleAtDepartment'] =
          roleAtDepartmentController.text.isEmpty
              ? 'head'
              : roleAtDepartmentController.text;
      if (imagePath != null && File(imagePath!).existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath('image', imagePath!),
        );
      }

      var response = await request.send();
      String responseData = await response.stream.bytesToString();

      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        debugPrint("Failed to decode JSON response: $e");
        _isNewEmployee = false;
        return;
      }

      if (response.statusCode == 200) {
        ToastHelper.showSuccess('${jsonData['message']}');
        if (context.mounted) {
          getEmployeeInDepartment(context, departmentID: id);
          Provider.of<DepartmentController>(
            context,
            listen: false,
          ).getDepartment(context, departmentID: id);
          Provider.of<DepartmentController>(
            context,
            listen: false,
          ).allDepartment(context);
          Navigator.pop(context);
        }
        fullNameController.clear();
        userNameController.clear();
        emailController.clear();
        phoneController.clear();
        passwordController.clear();
        countryIdController.clear();
        roleAtDepartmentController.clear();
        imagePath = null;
      } else {
        if (jsonData is Map && jsonData.containsKey('message')) {
          var errorMessage = jsonData['message'];
          if (errorMessage is List) {
            errorMessage = errorMessage.join(", ");
          }
          if (context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(errorMessage)));
          }
        }
      }
    } catch (e) {
      debugPrint("Error uploading $e");
    } finally {
      _isNewEmployee = false; // ✅ إيقاف التحميل بعد انتهاء الطلب
      notifyListeners();
    }
  }

  Future<void> updateEmployees(
    BuildContext context, {
    required id,
    required departmentId,
  }) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}${AppConstants.kEmployeesURL}/$id',
    );
    String token = '${prefs?.getString('token')}';

    _isNewEmployee = true; // ✅ تفعيل حالة التحميل
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'application/json';
      request.headers['Accept'] = 'application/json';
      request.headers['lang'] = 'ar';

      // إضافة البيانات الإضافية
      request.fields['_method'] = 'PUT';
      request.fields['fullName'] = fullNameController.text;
      request.fields['userName'] = userNameController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;
      request.fields['countryId'] = countryIdController.text;
      request.fields['roleAtDepartment'] =
          roleAtDepartmentController.text.isEmpty
              ? 'head'
              : roleAtDepartmentController.text;

      // ✅ إضافة الصورة فقط إذا كانت موجودة
      if (imagePath != null && File(imagePath!).existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath('image', imagePath!),
        );
      }

      var response = await request.send();
      String responseData = await response.stream.bytesToString();

      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        debugPrint("Failed to decode JSON response: $e");
        _isNewEmployee = false;
        return;
      }

      if (response.statusCode == 200 && context.mounted) {
        ToastHelper.showSuccess('${jsonData['message']}');
        await getEmployeeInDepartment(context, departmentID: departmentId);
        if (!context.mounted) return;
        Provider.of<DepartmentController>(
          context,
          listen: false,
        ).getDepartment(context, departmentID: departmentId);
        Provider.of<DepartmentController>(
          context,
          listen: false,
        ).allDepartment(context);
        Navigator.pop(context);
      } else {
        if (jsonData is Map && jsonData.containsKey('message')) {
          var errorMessage = jsonData['message'];
          if (errorMessage is List) {
            errorMessage = errorMessage.join(", ");
          }
          if(context.mounted) {
            ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(errorMessage)));
          }
        }
      }
    } catch (e) {
      debugPrint("Error uploading: $e");
    } finally {
      _isNewEmployee = false; // ✅ إيقاف التحميل بعد انتهاء الطلب
      notifyListeners();
    }
  }
}
