import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:arabian_peaks_app/features/home/controller/home_controller.dart';
import 'package:arabian_peaks_app/features/home/widgets/bottom_nav_bar.dart';
import 'package:arabian_peaks_app/helpers/api_checker.dart';
import 'package:flutter/cupertino.dart';
import  'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/api_response.dart';
import '../../../main.dart';
import '../../../shared/widgets/show_custom_snakbar_widget.dart';
import '../../../utils/toast_helper.dart';
import '../../company/screens/company_screen.dart';
import '../domain/domain/auth_repo_interface.dart';
import '../domain/models/get_the_contry_model.dart';
import '../widgets/forget_password/new_password_confirmed_successful.dart';
import '../widgets/forget_password/update_password_screen.dart';
import '../widgets/otp_screen.dart';

class AuthController with ChangeNotifier{
  AuthRepositoryInterface authRepoInterface ;
  final SharedPreferences? sharedPreferences;

  AuthController( {required this.authRepoInterface,required this.sharedPreferences});


  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameSignUp = TextEditingController();
  TextEditingController lastNameSignUp = TextEditingController();
  TextEditingController phoneSignUp = TextEditingController();
  TextEditingController emailSignUp = TextEditingController();
  TextEditingController passwordSignUp = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController ConfirmPassword = TextEditingController();
  TextEditingController signupFullNameController = TextEditingController();
  TextEditingController signupEmailController = TextEditingController();
  TextEditingController signupPhoneController = TextEditingController();
  TextEditingController signupPasswordController = TextEditingController();
  TextEditingController passwordUpdate = TextEditingController();

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isDeletingAccount = false;
  bool get isDeletingAccount => _isDeletingAccount;
  bool _logoutLoading = false;
  bool get logoutLoading => _logoutLoading;
  String? passwordResetToken ;
  GetTheContriesModel? _getTheContriesModel;
  GetTheContriesModel? get getTheContriesModel => _getTheContriesModel;



  String getUserToken() {
    return authRepoInterface.getUserToken();
  }
  Future<ApiResponse> login(context,{
    email,
    password
  }) async {
    _isLoading = true;
    notifyListeners();

    ApiResponse responseModel = await authRepoInterface.login(
      {
        'email': email,
        'password': password
      }
    );
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        if (responseModel.response?.data['status'] == 200) {
          authRepoInterface.saveUserToken(responseModel.response!.data['data']['token']) ;
          showCustomSnackBar('${responseModel.response!.data['message']}', context);
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => BottomNavBar()), (route) => false , );
        } else {
          showCustomSnackBar('${responseModel.response!.data['message']}',isError: true, context);
        }
      } else {
        _isLoading = false;
      }
    }catch (e) {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
    notifyListeners(); // Notify UI about loading completion
    return responseModel;
  }

  Future<ApiResponse> signUp(context) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel = await authRepoInterface.signUp(
      {
        'fullName': signupFullNameController.text,
        'email': signupEmailController.text,
        'phone': signupPhoneController.text,
        'password': signupPasswordController.text,
      }
    );

  try {
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false ;
      if (responseModel.response?.data['status'] == 201) {
        authRepoInterface.saveUserToken(responseModel.response!.data['data']['token']) ;
        ToastHelper.showSuccess(responseModel.response?.data['message']);
        Navigator.push(context, MaterialPageRoute(builder: (context) => OtpScreen(email: signupEmailController.text,isSignUp: true,)));
        signupFullNameController.clear() ;
        signupPhoneController.clear() ;
        signupPasswordController.clear() ;

      } else {
        ToastHelper.showWarning('${responseModel.response?.data['message']}');
      }
    }else {
      _isLoading = false;
    }
  }catch (e) {
    ApiChecker.checkApi(responseModel);
  }
    _isLoading = false;
    notifyListeners(); // Notify UI about loading completion
    return responseModel;
  }

  Future<ApiResponse> forgetPassword(context) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse responseModel =
    await authRepoInterface.forgetPassword(
      {
        'email': usernameController.text
      }
    );
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if(responseModel.response?.data['status'] == 200){
        ToastHelper.showSuccess(responseModel.response?.data['message']);
        Navigator.push(context, MaterialPageRoute(builder: (context) => OtpScreen(email:usernameController.text ,)));
      }else{
        ToastHelper.showWarning(responseModel.response?.data['message']);
      }
    } else {
      _isLoading = false;
    }

    _isLoading = false;
    notifyListeners();

    ApiResponse response =
    await authRepoInterface.forgetPassword(
      {
        'email': usernameController.text
      }
    );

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

    ApiResponse responseModel = await authRepoInterface.otp(
        {
          "email": usernameController.text, "otp": pinController.text
        });
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        passwordResetToken = '${ responseModel.response?.data['data']['passwordResetToken']}';
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => UpdatePasswordScreen()), (route) => false);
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

    ApiResponse responseModel = await authRepoInterface.verifyEmail(
        {
           "otp": pinController.text
        });
    try{
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _isLoading = false;
        if (responseModel.response?.data['status'] == 200) {
          passwordResetToken = '${ responseModel.response?.data['data']['passwordResetToken']}';
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => CompanyScreen()) , (route) => false);
          pinController.clear() ;
          ToastHelper.showSuccess('${responseModel.response?.data['message']}');
        } else {
          ToastHelper.showWarning('${responseModel.response?.data['message']}');
        }
      } else {
       ApiChecker.checkApi(responseModel);
      }
    }catch (e) {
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

    ApiResponse response = await authRepoInterface.updatePassword(
      {
        "token": passwordResetToken!,
        "password": passwordUpdate.text,
        "passwordConfirmation": ConfirmPassword.text,
      }
    );

    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;

      if (response.response?.data['status'] == 200) {
        ToastHelper.showSuccess(response.response?.data['message']);
        showCupertinoModalPopup(context: context, builder: (_) => const NewPasswordConfirmedSuccessful());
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
    notifyListeners() ;
    ApiResponse responseModel = await authRepoInterface.logout();

    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _logoutLoading = false;
      if (responseModel.response?.data['status'] == 200) {
        Navigator.pushAndRemoveUntil(
            context ,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false
        ) ;
        sharedPreferences?.remove('token');
        ToastHelper.showSuccess('${responseModel.response?.data['message']}');
        Provider.of<HomeController>(context,listen: false).setCurrentIndex(0) ;
      }
    } else {
      ApiChecker.checkApi(responseModel);
    }

    _logoutLoading = false;
    notifyListeners(); // Notify the UI that loading has completed
    return responseModel;
  }

  Future<ApiResponse> deleteAccount({
    required BuildContext context,
  }) async {
    _isDeletingAccount = true;
    notifyListeners();

    try {
      // الاتصال بمستودع حذف الحساب
      ApiResponse responseModel = await authRepoInterface.deleteAccount();

      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        prefs?.clear();
        prefs?.remove('token');
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false);
        Provider.of<HomeController>(context,listen: false).setCurrentIndex(0) ;
        // التحقق من الحالة وإظهار الرسالة المناسبة
      } else {
        ToastHelper.showWarning(
            '${responseModel.response?.data['message']['message']}');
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


  Future<ApiResponse> getCountry(
      context,
      ) async {
    _isLoading = true;
    ApiResponse responseModel = await authRepoInterface.getCountry();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {

      _isLoading = false;
      _getTheContriesModel =
          GetTheContriesModel.fromJson(responseModel.response!.data);
      if (_getTheContriesModel!.status == 200) {
      } else if (_getTheContriesModel!.status == 401) {}
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();

    return responseModel;
  }
  Future<void> updateToken(BuildContext context) async {
    await authRepoInterface.updateToken();
  }
}