import 'package:arabian_peaks_app/core/helpers/utils/preferences_helper.dart';
import 'package:arabian_peaks_app/features/auth/domain/models/countries_model.dart';
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:arabian_peaks_app/features/home/controller/home_controller.dart';
import 'package:arabian_peaks_app/features/home/widgets/bottom_nav_bar.dart';
import 'package:arabian_peaks_app/core/helpers/utils/api_checker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/data/models/api_response.dart';
import '../../../app/main.dart';
import '../../../core/shared/widgets/show_custom_snakbar_widget.dart';
import '../../../core/helpers/utils/toast_helper.dart';
import '../../company/screens/company_screen.dart';
import '../domain/domain/auth_repo_interface.dart';
import '../widgets/forget_password/new_password_confirmed_successful.dart';
import '../widgets/forget_password/update_password_screen.dart';
import '../widgets/otp_screen.dart';

class AuthController with ChangeNotifier {
  AuthRepositoryInterface authRepoInterface;

  final SharedPreferences? sharedPreferences;

  AuthController({
    required this.authRepoInterface,
    required this.sharedPreferences,
  });

  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameSignUp = TextEditingController();
  TextEditingController lastNameSignUp = TextEditingController();
  TextEditingController phoneSignUp = TextEditingController();
  TextEditingController emailSignUp = TextEditingController();
  TextEditingController passwordSignUp = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController signupFullNameController = TextEditingController();
  TextEditingController signupEmailController = TextEditingController();
  TextEditingController signupPhoneController = TextEditingController();
  TextEditingController signupPasswordController = TextEditingController();
  TextEditingController passwordUpdate = TextEditingController();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isLoginLoading = false;

  bool get isLoginLoading => _isLoginLoading;

  bool _isDeletingAccount = false;

  bool get isDeletingAccount => _isDeletingAccount;
  bool _logoutLoading = false;

  bool get logoutLoading => _logoutLoading;
  String? passwordResetToken;

  CountriesModel? _countriesModel;

  CountriesModel? get countriesModel => _countriesModel;
  List<Map<String, String>> countries = [];
  Map<String, int> countryIDLengths = {};
  Map<String, int> countryPhoneLengths = {};
  String selectedCode = "+20"; // Default: Egypt
  String selectedCountry = "Egypt"; // Default country name

  String? getUserToken() {
    return authRepoInterface.getUserToken();
  }

  Future<ApiResponse> login(context, {email, password}) async {
    _isLoginLoading = true;
    notifyListeners();

    ApiResponse responseModel = await authRepoInterface.login({
      'email': email,
      'password': password,
    });
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoginLoading = false;
        if (responseModel.response?.data['status'] == 200) {
          authRepoInterface.saveUserToken(
            responseModel.response!.data['data']['token'],
          );
          showCustomSnackBar(
            '${responseModel.response!.data['message']}',
            context,
          );
          PreferencesHelper.saveUserRole(
            responseModel.response?.data['data']['user']['roleAtDepartment'] ??
                '',
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => BottomNavBar()),
            (route) => false,
          );
        } else {
          showCustomSnackBar(
            '${responseModel.response!.data['message']}',
            isError: true,
            context,
          );
        }
      } else {
        _isLoginLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoginLoading = false;
    notifyListeners(); // Notify UI about loading completion
    return responseModel;
  }

  Future<ApiResponse> signUp(context) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await authRepoInterface.signUp({
      'fullName': signupFullNameController.text,
      'email': signupEmailController.text.toLowerCase(),
      'phone': signupPhoneController.text,
      'password': signupPasswordController.text,
    });

    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        if (responseModel.response?.data['status'] == 201) {
          authRepoInterface.saveUserToken(
            responseModel.response!.data['data']['token'],
          );
          ToastHelper.showSuccess(responseModel.response?.data['message']);
          if (responseModel.response?.data['enableOtp'] == true) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) => OtpScreen(
                      email: signupEmailController.text,
                      isSignUp: true,
                    ),
              ),
            );
          } else {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => CompanyScreen()),
              (route) => false,
            );
          }
          signupFullNameController.clear();
          signupPhoneController.clear();
          signupPasswordController.clear();
        } else {
          ToastHelper.showWarning('${responseModel.response?.data['message']}');
        }
      } else {
        _isLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners(); // Notify UI about loading completion
    return responseModel;
  }

  Future<ApiResponse> forgetPassword(context) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await authRepoInterface.forgetPassword({
      'email': usernameController.text,
    });
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        ToastHelper.showSuccess(responseModel.response?.data['message']);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpScreen(email: usernameController.text),
          ),
        );
      } else {
        ToastHelper.showWarning(responseModel.response?.data['message']);
      }
    } else {
      _isLoading = false;
    }

    _isLoading = false;
    notifyListeners();

    ApiResponse response = await authRepoInterface.forgetPassword({
      'email': usernameController.text,
    });

    if (response.response != null && response.response?.statusCode == 200) {
    } else {
      ApiChecker.checkApi(response);
    }

    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<ApiResponse> postOtp(context, String otp) async {
    _isLoading = true;
    notifyListeners();

    ApiResponse responseModel = await authRepoInterface.otp({
      "email": usernameController.text,
      "otp": pinController.text,
    });
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        passwordResetToken =
            '${responseModel.response?.data['data']['passwordResetToken']}';
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => UpdatePasswordScreen()),
          (route) => false,
        );
      } else {
        ToastHelper.showWarning('${responseModel.response?.data['message']}');
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }

    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  // --------------------------- SignUp Otp -------------------------------- //
  Future<ApiResponse> postSignUpOtp(context, String otp) async {
    _isLoading = true;
    notifyListeners();

    ApiResponse responseModel = await authRepoInterface.verifyEmail({
      "otp": pinController.text,
    });
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        if (responseModel.response?.data['status'] == 200) {
          passwordResetToken =
              '${responseModel.response?.data['data']['passwordResetToken']}';
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => CompanyScreen()),
            (route) => false,
          );
          pinController.clear();
          ToastHelper.showSuccess('${responseModel.response?.data['message']}');
        } else {
          ToastHelper.showWarning('${responseModel.response?.data['message']}');
        }
      } else {
        ApiChecker.checkApi(responseModel);
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  // --------------------------- SignUp Otp -------------------------------- //
  Future<void> updatePassword(context) async {
    _isLoading = true;
    notifyListeners();

    ApiResponse response = await authRepoInterface.updatePassword({
      "token": passwordResetToken!,
      "password": passwordUpdate.text,
      "passwordConfirmation": confirmPassword.text,
    });

    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;

      if (response.response?.data['status'] == 200) {
        ToastHelper.showSuccess(response.response?.data['message']);
        showCupertinoModalPopup(
          context: context,
          builder: (_) => const NewPasswordConfirmedSuccessful(),
        );
      } else {
        ToastHelper.showWarning(response.response?.data['message']);
      }
    } else {
      ApiChecker.checkApi(response);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<ApiResponse> logout(context) async {
    _logoutLoading = true;
    notifyListeners();
    ApiResponse responseModel = await authRepoInterface.logout();

    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _logoutLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
          (route) => false,
        );
        sharedPreferences?.remove('token');
        PreferencesHelper.clearToLogout();
        ToastHelper.showSuccess('${responseModel.response?.data['message']}');
        Provider.of<HomeController>(context, listen: false).setCurrentIndex(0);
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }

    _logoutLoading = false;
    notifyListeners(); // Notify the UI that loading has completed
    return responseModel;
  }

  Future<ApiResponse> deleteAccount({required BuildContext context}) async {
    _isDeletingAccount = true;
    notifyListeners();

    try {
      ApiResponse responseModel = await authRepoInterface.deleteAccount();

      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        prefs?.clear();
        prefs?.remove('token');
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
          );
          Provider.of<HomeController>(
            context,
            listen: false,
          ).setCurrentIndex(0);
        }
      } else {
        ToastHelper.showWarning(
          '${responseModel.response?.data['message']['message']}',
        );
        // التعامل مع الأخطاء القادمة من السيرفر
        _isDeletingAccount = false;
      }
    } catch (e) {
      // التعامل مع الأخطاء غير المتوقعة
      ToastHelper.showError("حدث خطأ أثناء محاولة حذف الحساب: $e");
    }

    _isDeletingAccount = false;
    notifyListeners();

    return ApiResponse.withError("تمت محاولة الحذف.");
  }

  Future<ApiResponse> getCountry(context) async {
    _isLoading = true;

    ApiResponse responseModel = await authRepoInterface.getCountry();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _countriesModel = CountriesModel.fromJson(responseModel.response!.data);
      if (_countriesModel!.status == 200 && _countriesModel!.data != null) {
        // Map backend data to countries list, filtering out invalid entries
        countries =
            _countriesModel!.data!
                .map((country) {
                  return {
                    'code': country.code ?? '',
                    'name': country.arabicTitle ?? country.title ?? '',
                    'flag': country.flag ?? '',
                  };
                })
                .where((country) => country['code']!.isNotEmpty)
                .toList();

        // Populate countryIDLengths and countryPhoneLengths
        countryIDLengths = {
          for (var country in _countriesModel!.data!)
            if (country.code != null &&
                country.phoneLengthWithZero != null &&
                int.parse(country.phoneLengthWithZero!) > 0)
              country.code!: int.parse(country.phoneLengthWithZero!),
        };

        countryPhoneLengths = {
          for (var country in _countriesModel!.data!)
            if (country.code != null &&
                country.phoneLength != null &&
                int.parse(country.phoneLength!) > 0)
              country.code!: int.parse(country.phoneLength!),
        };

        // If no valid countries are found, set a default
        if (countries.isEmpty) {
          countries = [
            {'code': '+20', 'name': 'Egypt', 'flag': '🇪🇬'},
          ];
          countryIDLengths = {'+20': 14};
          countryPhoneLengths = {'+20': 10};
          selectedCode = '+20';
          selectedCountry = 'Egypt';
        } else {
          // Set default country to the first valid country
          selectedCode = countries.first['code']!;
          selectedCountry = countries.first['name']!;
        }
      }
      _isLoading = false;
    } else {
      _isLoading = false;
      // Fallback to default if API fails
      countries = [
        {'code': '+20', 'name': 'Egypt', 'flag': '🇪🇬'},
      ];
      countryIDLengths = {'+20': 14};
      countryPhoneLengths = {'+20': 10};
      selectedCode = '+20';
      selectedCountry = 'Egypt';
    }

    notifyListeners();
    return responseModel;
  }

  void setCountryByPhoneNumber(String phoneNumber) {
    String cleanedPhone = phoneNumber.replaceAll(RegExp(r'\D'), '');

    for (var country in countries) {
      String codeDigits = country['code']!.replaceAll('+', '');
      if (cleanedPhone.startsWith(codeDigits)) {
        selectedCode = country['code']!;
        selectedCountry = country['name']!;
        return;
      }
    }

    // إذا الرقم لا يحتوي على كود معروف، نستخدم الدولة الافتراضية
    selectedCode = "+966";
    selectedCountry =
        countries.firstWhere(
          (c) => c["code"] == "+966",
          orElse: () => countries.first,
        )["name"]!;
  }

  // Method to select a country
  void selectCountry(String code, String name) {
    selectedCode = code;
    selectedCountry = name;
    notifyListeners();
  }

  void handlePhoneFromBackend(
    String fullPhoneNumber, {
    TextEditingController? controller,
  }) {
    final cleanedPhone = fullPhoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    // ترتيب الدول من الأطول للأقصر لتجنب تطابق خاطئ
    final sortedCountries = [...countries]
      ..sort((a, b) => b['code']!.length.compareTo(a['code']!.length));

    for (var country in sortedCountries) {
      final code = country['code']!;
      if (cleanedPhone.startsWith(code)) {
        selectedCode = code;
        selectedCountry = country['name']!;
        notifyListeners();

        // إزالة الكود من الرقم وإضافته داخل الكنترولر
        final codeWithoutPlus = code.replaceAll('+', '');
        String localPhone = cleanedPhone.substring(codeWithoutPlus.length);

        if (controller != null) {
          controller.text = localPhone;
        } else {
          signupPhoneController.text = localPhone;
        }
        break;
      }
    }
  }

  Future<void> updateToken(BuildContext context) async {
    await authRepoInterface.updateToken();
  }
}
