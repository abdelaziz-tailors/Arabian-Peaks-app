import 'package:arabian_peaks_app/features/profile/domain/domain/profile_repo_interface.dart';
import 'package:arabian_peaks_app/helpers/api_checker.dart';
import 'package:flutter/material.dart';
import '../../../data/models/api_response.dart';
import '../../../utils/toast_helper.dart';
import '../domain/models/about_us_model.dart';
import '../domain/models/profile_model.dart';
import '../domain/models/terms_conditions_model.dart';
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

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  ProfileModel? _myProfileModel;
  ProfileModel? get myProfileModel => _myProfileModel;
   AboutUsModel? _aboutUsModel;
   AboutUsModel? get aboutUsModel => _aboutUsModel;
   TermsConditionsModel? _termsConditionsModel;
   TermsConditionsModel? get termsAndConditionsModel => _termsConditionsModel;


  Future<ApiResponse> getMyProfile(context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.myProfileUserRepo();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _myProfileModel = ProfileModel.fromJson(responseModel.response!.data);

    } else {
      ApiChecker.checkApi(responseModel);
    }
    _isLoading = false;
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
       _termsConditionsModel =
           TermsConditionsModel.fromJson(responseModel.response!.data);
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
     notifyListeners() ;
     ApiResponse responseModel = await repositoryInterface.contactUsSendMessage(
        {
          'name': fullNameController.text,
          'email': emailController.text,
          'phone': phoneController.text,
          'message': messageController.text
        }
     );
     if (responseModel.response != null && responseModel.response?.statusCode == 200) {
       _isLoading = false;
       if(responseModel.response?.data['status'] == 200){
         ToastHelper.showSuccess('${responseModel.response?.data['message']??''}');
         Navigator.pop(context) ;
         fullNameController.clear() ;
         emailController.clear() ;
         phoneController.clear() ;
         messageController.clear() ;
       }else{
         ToastHelper.showWarning('${responseModel.response?.data['message']??''}');
       }
     } else {
      ApiChecker.checkApi(responseModel);
     }
     _isLoading = false;
     notifyListeners();
     return responseModel;
   }


}
