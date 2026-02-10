import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:arabian_peaks_app/features/auth/widgets/forget_password/new_password_confirmed_successful.dart';
import 'package:arabian_peaks_app/features/auth/widgets/otp_screen.dart';
import 'package:arabian_peaks_app/features/profile/domain/domain/profile_repo_interface.dart';
import 'package:arabian_peaks_app/helpers/api_checker.dart';
import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/models/api_response.dart';
import '../../../utils/toast_helper.dart';
import '../domain/models/about_us_model.dart';
import '../domain/models/profile_model.dart';
import '../domain/models/terms_conditions_model.dart';
import 'package:http/http.dart' as http;

class ProfileController with ChangeNotifier {
  ProfileRepositoryInterface repositoryInterface;

  ProfileController({required this.repositoryInterface});
  // ------------------ TextEditingController --------------- //
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  TextEditingController idNumberController = TextEditingController();
  TextEditingController expireDateController = TextEditingController();
  TextEditingController expirationDate = TextEditingController();
  // ------------------ TextEditingController --------------- //

  // ------------------ Change Password --------------- //

  TextEditingController currentPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  bool isSwitched = true;

  void changeSwitched() {
    isSwitched = true;
    notifyListeners();
  }

  bool logoutAllDevices = false;

  void changeLogoutAllDevices() {
    logoutAllDevices = !logoutAllDevices;
    log('logoutAllDevices: $logoutAllDevices');
    notifyListeners();
  }
  // ------------------ Change Password --------------- //

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _updateProfileLoading = false;
  bool get updateProfileLoading => _updateProfileLoading;
  ProfileModel? _myProfileModel;
  ProfileModel? get myProfileModel => _myProfileModel;
  AboutUsModel? _aboutUsModel;
  AboutUsModel? get aboutUsModel => _aboutUsModel;
  TermsConditionsModel? _termsConditionsModel;
  TermsConditionsModel? get termsAndConditionsModel => _termsConditionsModel;
  String? imagePath;

  final ImagePicker picker = ImagePicker();
  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      imagePath = pickedFile.path;
      notifyListeners();
    }
  }

  Future<ApiResponse> getMyProfile(context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.myProfileUserRepo();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _myProfileModel = ProfileModel.fromJson(responseModel.response!.data);

      checkAccountVerification(context);
    } else {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> checkAccountVerification(context) async {
    ApiResponse responseModel =
        await repositoryInterface.checkAccountVerification();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      Map<String, dynamic> title =
          responseModel.response?.data['data']!['title'];
      bool? enableOtp = title['enableOtp'];
      if (enableOtp == true) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => OtpScreen(
                  email: _myProfileModel!.data!.email!,
                  isSignUp: true,
                ),
          ),
        );
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> aboutUs(context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.aboutUs();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _aboutUsModel = AboutUsModel.fromJson(responseModel.response!.data);
      if (_aboutUsModel!.status == 200) {
      } else if (_aboutUsModel!.status == 401) {}
    } else {
      _isLoading = false;
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();

    return responseModel;
  }

  Future<ApiResponse> termsAndConditions(context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.termsAndConditions();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _termsConditionsModel = TermsConditionsModel.fromJson(
        responseModel.response!.data,
      );
    } else {
      _isLoading = false;
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();

    return responseModel;
  }

  Future<ApiResponse> contactUsSendMessage(context) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.contactUsSendMessage({
      'fullName': fullNameController.text,
      'email': emailController.text,
      'phone': phoneController.text,
      'message': messageController.text,
    });
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        ToastHelper.showSuccess(
          '${responseModel.response?.data['message'] ?? ''}',
        );
        Navigator.pop(context);
        fullNameController.clear();
        emailController.clear();
        phoneController.clear();
        messageController.clear();
      } else {
        ToastHelper.showWarning(
          '${responseModel.response?.data['message'] ?? ''}',
        );
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  void initializeControllers() {
    fullNameController.text = myProfileModel?.data?.fullName ?? "";
    emailController.text = myProfileModel?.data?.email ?? "";
    phoneController.text = myProfileModel?.data?.phone ?? "";
  }

  Future<void> updateProfile(context) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/me/profile');
    String token = '${prefs?.getString('token')}';
    _updateProfileLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['lang'] = '${prefs?.getString('lang')}';
      request.fields['phone'] = phoneController.text;
      request.fields['fullName'] = fullNameController.text;
      request.fields['email'] = emailController.text;
      request.fields['_method'] = 'PUT';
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
        _updateProfileLoading = false;
        notifyListeners();
        return;
      }

      if (response.statusCode == 200) {
        if (jsonData['status'] == 200) {
          Navigator.pop(context);
          imagePath = null;
          getMyProfile(context);
          ToastHelper.showSuccess(jsonData['message'] ?? 'حدث خطأ غير معروف');
        } else {
          ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
        }
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } catch (_, _) {
    } finally {
      _updateProfileLoading = false;
      notifyListeners();
    }
  }

  Future<ApiResponse> changePassword(
    context, {
    required currentPassword,
    required newPassword,
    required confirmPassword,
  }) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await repositoryInterface.changePassword({
      'currentPassword': currentPassword,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
      'logoutAllDevices': logoutAllDevices,
    });
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        repositoryInterface.saveUserToken(
          responseModel.response!.data['data']['token'],
        );
        showCupertinoModalPopup(
          context: context,
          builder:
              (_) => NewPasswordConfirmedSuccessful(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              ),
        );
      } else {
        ToastHelper.showWarning(
          '${responseModel.response?.data['message'] ?? ''}',
        );
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }
}
