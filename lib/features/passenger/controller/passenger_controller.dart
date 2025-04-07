import 'dart:convert';
import 'dart:io';
import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/reserve/controller/reserve_controller.dart';
import 'package:arabian_peaks_app/helpers/api_checker.dart';
import 'package:http/http.dart' as http;
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../../data/models/api_response.dart';
import '../../../main.dart';
import '../../../utils/flutter_toast.dart';
import '../../../utils/toast_helper.dart';
import '../domain/domain/passenger_repo_interface.dart';
import '../domain/models/passenger_details_model.dart';
import '../screens/passanger_details.dart';

class PassengerController with ChangeNotifier {
  final PassengerRepositoryInterface repositoryInterface;

  PassengerController({required this.repositoryInterface});



  ///  Setter
  bool _isLoading = false;
  bool _passengersLoading = false;
  bool _removePassengersLoading = false;
  PassengerDetailsModel? _passengerDetailsModel ;

  /// Getters
  bool get isLoading => _isLoading;
  bool get passengersLoading => _passengersLoading;
  PassengerDetailsModel? get passengerDetailsModel => _passengerDetailsModel ;
  bool get removePassengersLoading => _removePassengersLoading ;

  /// Var
  String? idCardFront;
  String? idCardBack;

  /// Text Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController nationalIdController = TextEditingController();
  TextEditingController nationalExpiryController = TextEditingController();
@override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nationalIdController.dispose();
    nationalExpiryController.dispose();
    super.dispose();
  }
  /// تحديث صورة الهوية الخلفية
  void setFrontIdImage(String imagePath) {
    idCardFront = imagePath;
    notifyListeners();
  }
  void setBackIdImage(String imagePath) {
    idCardBack = imagePath;
    notifyListeners();
  }

  Future<ApiResponse> getPassenger(BuildContext context) async {
    _isLoading = true;
    ApiResponse responseModel = await repositoryInterface.getPassengers();
    if (responseModel.response != null &&
        responseModel.response?.statusCode == 200) {
      _isLoading = false;
      _passengerDetailsModel = PassengerDetailsModel.fromJson(responseModel.response?.data);
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  // Future<void> addPassengers(context) async {
  //   final uri = Uri.parse('${AppConstants.baseUrl}reservations/${prefs?.getString('reservationId')}/passengers');
  //   String token = prefs?.getString('token') ?? '';
  //   _passengersLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     var request = http.MultipartRequest('POST', uri);
  //     request.headers['Authorization'] = 'Bearer $token';
  //     request.headers['Accept-Language'] = '${prefs?.getString('lang')}';
  //     request.fields['fullName'] = nameController.text;
  //     request.fields['email'] = emailController.text;
  //     request.fields['phone'] = phoneController.text;
  //     request.fields['nationalId'] = nationalIdController.text;
  //     request.fields['nationalIdExpireDate'] = nationalExpiryController.text;
  //
  //     if (idCardFront != null && File(idCardFront!).existsSync() &&
  //         idCardBack != null && File(idCardBack!).existsSync()) {
  //       request.files.add(await http.MultipartFile.fromPath('idCardFront', idCardFront!));
  //       request.files.add(await http.MultipartFile.fromPath('idCardBack', idCardBack!));
  //     } else {
  //       ToastHelper.showError('صورة الهوية غير موجودة');
  //       _passengersLoading = false;
  //       return;
  //     }
  //
  //     var response = await request.send();
  //     String responseData = await response.stream.bytesToString();
  //     dynamic jsonData;
  //     try {
  //       jsonData = jsonDecode(responseData);
  //     } catch (e) {
  //       _passengersLoading = false;
  //       return;
  //     }
  //
  //     if (response.statusCode == 200 && jsonData['status'] == 200) {
  //       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const PassengersDetails()), (route) => false , );
  //       nationalExpiryController.clear() ;
  //       nationalIdController.clear() ;
  //       nameController.clear() ;
  //       emailController.clear() ;
  //       phoneController.clear() ;
  //     } else {
  //       ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
  //     }
  //   } catch (e, stackTrace) {
  //     print("StackTrace: $stackTrace");
  //   } finally {
  //     _passengersLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> addPassengers(context) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/reservations/${prefs?.getString('reservationId')}/passengers');
    String token = prefs?.getString('token') ?? '';
    _passengersLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['lang'] = '${prefs?.getString('lang')}';
      request.fields['fullName'] = nameController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;
      request.fields['nationalId'] = nationalIdController.text;
      request.fields['nationalIdExpireDate'] = nationalExpiryController.text;

      if (idCardFront != null && File(idCardFront!).existsSync() &&
          idCardBack != null && File(idCardBack!).existsSync()) {
        request.files.add(await http.MultipartFile.fromPath('idCardFront', idCardFront!));
        request.files.add(await http.MultipartFile.fromPath('idCardBack', idCardBack!));
      } else {
        ToastHelper.showError('صورة الهوية غير موجودة');
        _passengersLoading = false;
        return;
      }

      var response = await request.send();
      String responseData = await response.stream.bytesToString();
      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        _passengersLoading = false;
        return;
      }

      if (response.statusCode == 200 && jsonData['status'] == 200) {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const PassengersDetails()), (route) => false , );
        nationalExpiryController.clear() ;
        nationalIdController.clear() ;
        nameController.clear() ;
        emailController.clear() ;
        phoneController.clear() ;
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } catch (e, stackTrace) {
      print("StackTrace: $stackTrace");
    } finally {
      _passengersLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePassengers(context, {passengerId}) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/passengers/$passengerId');
    String token =  prefs?.getString('token') ?? '';
    _passengersLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept-Language'] = '${prefs?.getString('lang')}';
      request.fields['fullName'] = nameController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;
      request.fields['nationalId'] = nationalIdController.text;
      request.fields['nationalIdExpireDate'] = nationalExpiryController.text;
      request.fields['_method'] = 'PUT';

      // التحقق مما إذا كانت الصورة محلية أو تحتاج إلى تحميل
      File? frontFile = await _getLocalOrDownloadFile(idCardFront);
      File? backFile = await _getLocalOrDownloadFile(idCardBack);

      if (frontFile != null && backFile != null) {
        request.files.add(await http.MultipartFile.fromPath('idCardFront', frontFile.path));
        request.files.add(await http.MultipartFile.fromPath('idCardBack', backFile.path));
      } else {
        ToastHelper.showError('فشل تحميل صورة الهوية');
        _passengersLoading = false;
        notifyListeners();
        return;
      }

      var response = await request.send();
      String responseData = await response.stream.bytesToString();

      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        _passengersLoading = false;
        notifyListeners();
        return;
      }

      if (response.statusCode == 200 && jsonData['status'] == 200) {
        Navigator.pop(context);
        getPassenger(context);
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } catch (e, stackTrace) {
      print("Error uploading: $e");
      print("StackTrace: $stackTrace");
    } finally {
      _passengersLoading = false;
      notifyListeners();
    }
  }

// التحقق مما إذا كان الملف محليًا أو يحتاج إلى تحميله
  Future<File?> _getLocalOrDownloadFile(String? path) async {
    if (path == null) return null;

    File file = File(path);
    if (file.existsSync()) {
      return file; // الملف محلي، استخدمه مباشرةً
    } else {
      return await _downloadImage(path); // الملف رابط، قم بتنزيله
    }
  }

// دالة لتحميل الصورة من الرابط
  Future<File?> _downloadImage(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
        await file.writeAsBytes(response.bodyBytes);
        return file;
      }
    } catch (e) {
      print("Error downloading image: $e");
    }
    return null;
  }

  Future<ApiResponse> deletePassenger( context,
      {required id,
      reservationsId
      }) async {
    _removePassengersLoading = true;
    notifyListeners();

    // Fetching input values

    ApiResponse responseModel = await repositoryInterface.deletePassenger(id);
   try{
     if (responseModel.response != null &&
         responseModel.response?.statusCode == 200) {
       _removePassengersLoading = false ;
       final data = responseModel.response?.data;
       if(data['status'] == 200 ){
         FlutterToast.showToast('${data['message']}',type: ToastType.success);
         Navigator.pop(context);
         getPassenger(context) ;
         Provider.of<BookingController>(context,listen: false).fetchOneReservations(context, id: reservationsId);
       }
     } else {
       FlutterToast.showToast('${responseModel.response?.data['message']}',type: ToastType.warning);
       _removePassengersLoading = false;
     }
   }catch(e){
     ApiChecker.checkApi(responseModel);
   }

    _removePassengersLoading = false;
    notifyListeners();
    return responseModel;
  }

}
