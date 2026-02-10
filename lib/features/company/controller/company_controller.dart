import 'dart:convert';
import 'dart:io';

import 'package:arabian_peaks_app/features/company/domain/domain/company_repo_interface.dart';
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/models/api_response.dart';
import '../../../helpers/api_checker.dart';
import '../../../main.dart';
import '../../../shared/component/dialog/congratulations_dialog.dart';
import '../../../utils/toast_helper.dart';
import '../domain/models/profile_company_model.dart';
import '../domain/models/region_model.dart';
import 'package:http/http.dart' as http;

class CompanyController with ChangeNotifier {
  CompanyRepositoryInterface companyRepositoryInterface;

  CompanyController({required this.companyRepositoryInterface});

  TextEditingController companyNameController = TextEditingController();
  TextEditingController companyDescriptionController = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? countryId;
  GetMyProfileCompany? _getMyProfileCompany;
  GetMyProfileCompany? get getMyProfileCompany => _getMyProfileCompany;
  List<RegionModel> _regions = [];
  String? regionTitle;
  String? regionId;
  final ImagePicker picker = ImagePicker();
  String? imagePath;
  String? userAddCompany;
  List<RegionModel> get regions => _regions;

  Future<void> loadRegions() async {
    await companyRepositoryInterface.fetchAndSaveRegions();
    _regions = companyRepositoryInterface.getAllRegions();
    notifyListeners();
  }

  void search(String query) {
    _regions = companyRepositoryInterface.searchRegions(query);
    notifyListeners();
  }

  void setRegions(
    TextEditingController regions,
    TextEditingController regionsId,
  ) {
    regions.text = regionTitle!;
    regionId = regionId;
    regionsId.text = regionId!;
    notifyListeners();
  }

  Future<ApiResponse> getMyCompanyProfile(BuildContext context) async {
    _isLoading = true;
    ApiResponse responseModel = await companyRepositoryInterface.getMyCompany();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _getMyProfileCompany = GetMyProfileCompany.fromJson(
        responseModel.response!.data,
      );
    } else {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();

    return responseModel;
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      imagePath = pickedFile.path;
      notifyListeners(); // 🔔 تحديث الواجهة
    }
  }

  void sendUserAddCompany(String? value) {
    userAddCompany = value;
    notifyListeners();
  }

  void clearTextControllers() {
    companyNameController.clear();
    companyDescriptionController.clear();
    imagePath = null;
  }

  Future<void> addCompany(BuildContext context) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/me/company');
    String token = '${prefs?.getString('token')}';

    _isLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'application/json';
      request.headers['Accept'] = 'application/json';
      request.headers['lang'] = 'ar';

      // إضافة البيانات
      request.fields['name'] = companyNameController.text;
      request.fields['description'] = companyDescriptionController.text;

      if (countryId != null) {
        request.fields['countryId'] = countryId!;
      }

      // ✅ الصورة اختيارية
      if (imagePath != null && File(imagePath!).existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath('logo', imagePath!),
        );
      }

      var response = await request.send();
      String responseData = await response.stream.bytesToString();

      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        debugPrint("Failed to decode JSON response: $e");
        _isLoading = false;
        return;
      }

      if (response.statusCode == 200) {
        ToastHelper.showSuccess('${jsonData['message']}');

        if (context.mounted) {
          showDialog(
            context: context,
            builder:
                (context) => CongratulationsDialog(
                  title: 'Congratulations!',
                  message: 'Your account has been successfully created',
                  buttonText: 'Get Started',
                  buttonColor: ColorResources.primaryColor2700,
                  textButtonColor: Colors.white,
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.of(context).pop();
                    }
                  },
                ),
          );
        }

        userAddCompany = '${jsonData['status']}';
        if (context.mounted) getMyCompanyProfile(context);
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
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateCompany(context) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/me/company');
    String token = '${prefs?.getString('token')}';

    _isLoading = true; // تفعيل حالة التحميل
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'lang': 'ar',
      });

      request.fields['_method'] = 'PUT';
      request.fields['name'] = companyNameController.text;
      request.fields['description'] = companyDescriptionController.text;

      if (countryId != null) {
        request.fields['countryId'] = countryId!;
      }

      // ✅ الصورة اختيارية
      if (imagePath != null && File(imagePath!).existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath('logo', imagePath!),
        );
      }

      if (request.files.isNotEmpty) {}

      var response = await request.send();
      String responseData = await response.stream.bytesToString();
      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      if (response.statusCode == 200) {
        ToastHelper.showSuccess('${jsonData['message']}');
        Navigator.pop(context);
        getMyCompanyProfile(context);
      } else {
        String errorMessage = jsonData['message'] ?? "حدث خطأ غير متوقع";
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    } catch (_) {
    } finally {
      _isLoading = false; // إيقاف التحميل بعد انتهاء الطلب
      notifyListeners();
    }
  }
}
