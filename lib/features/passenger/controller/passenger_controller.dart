import 'dart:convert';
import 'dart:io';
import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:intl/intl.dart';
import 'package:arabian_peaks_app/helpers/api_checker.dart';
import 'package:http/http.dart' as http;
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:flutter/material.dart';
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
  PassengerDetailsModel? _passengerDetailsModel;

  /// Getters
  bool get isLoading => _isLoading;
  bool get passengersLoading => _passengersLoading;
  PassengerDetailsModel? get passengerDetailsModel => _passengerDetailsModel;
  bool get removePassengersLoading => _removePassengersLoading;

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
      _passengerDetailsModel = PassengerDetailsModel.fromJson(
        responseModel.response?.data,
      );
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }

  Future<void> addPassengers(context) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}v1/reservations/${prefs?.getString('reservationId')}/passengers',
    );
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

      if (idCardFront != null &&
          File(idCardFront!).existsSync() &&
          idCardBack != null &&
          File(idCardBack!).existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath('idCardFront', idCardFront!),
        );
        request.files.add(
          await http.MultipartFile.fromPath('idCardBack', idCardBack!),
        );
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
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const PassengersDetails()),
          (route) => false,
        );
        nationalExpiryController.clear();
        nationalIdController.clear();
        nameController.clear();
        emailController.clear();
        phoneController.clear();
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } catch (e, stackTrace) {
      debugPrint("StackTrace: $stackTrace");
    } finally {
      _passengersLoading = false;
      notifyListeners();
    }
  }

  Future<void> addFileToRequest({
    required http.MultipartRequest request,
    required String fieldName,
    required String? pathOrUrl,
  }) async {
    if (pathOrUrl == null) return;

    if (pathOrUrl.startsWith('http')) {
      // الصورة من الإنترنت → ما تضيفها في Multipart
      // ممكن تخلي السيرفر يحتفظ بالرابط زي ما هو، أو تتجاهل الإضافة
      debugPrint('$fieldName is a remote image, skipping upload');
    } else {
      final file = File(pathOrUrl);
      if (file.existsSync()) {
        request.files.add(
          await http.MultipartFile.fromPath(fieldName, pathOrUrl),
        );
      } else {
        throw Exception('الملف المحلي $fieldName غير موجود');
      }
    }
  }

  String formatDateForServer(String input) {
    try {
      // يفترض أن التاريخ داخل النص يكون مثل 01-01-2030
      final parsed = DateFormat('dd-MM-yyyy').parseStrict(input);
      return DateFormat('yyyy-MM-dd').format(parsed);
    } catch (e) {
      debugPrint('خطأ في تنسيق التاريخ: $input');
      return input;
    }
  }

  Future<void> updatePassengers(
    BuildContext context, {
    passengerId,
    reservationsId,
  }) async {
    final uri = Uri.parse('${AppConstants.baseUrl}v1/passengers/$passengerId');
    final token = prefs?.getString('token') ?? '';
    _passengersLoading = true;
    notifyListeners();

    try {
      final request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'application/json; charset=UTF-8';
      request.headers['Accept'] = 'application/json';
      request.headers[AppConstants.dioLang] = prefs?.getString('lang') ?? '';
      request.fields['fullName'] = nameController.text;
      request.fields['email'] = emailController.text;
      request.fields['phone'] = phoneController.text;
      request.fields['nationalId'] = nationalIdController.text;
      request.fields['nationalIdExpireDate'] = formatDateForServer(
        nationalExpiryController.text,
      );

      // أضف هذا فقط إذا السيرفر يتطلب PUT
      request.fields['_method'] = 'PUT';

      // رفع الصور إن وجدت وكانت من ملف محلي فقط
      try {
        await addFileToRequest(
          request: request,
          fieldName: 'idCardFront',
          pathOrUrl: idCardFront,
        );
        await addFileToRequest(
          request: request,
          fieldName: 'idCardBack',
          pathOrUrl: idCardBack,
        );
      } catch (e) {
        ToastHelper.showError(e.toString());
        _passengersLoading = false;
        notifyListeners();
        return;
      }

      // إرسال الطلب
      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      dynamic jsonData;
      try {
        jsonData = jsonDecode(responseData);
      } catch (e) {
        debugPrint('فشل في تحليل JSON: $responseData');
        _passengersLoading = false;
        notifyListeners();
        return;
      }

      debugPrint('RESPONSE JSON: $jsonData');

      if (response.statusCode == 200 &&
          jsonData['status'] == 200 &&
          context.mounted) {
        Navigator.pop(context);
        getPassenger(context);
        Provider.of<BookingController>(
          context,
          listen: false,
        ).fetchOneReservations(context, id: reservationsId);
        ToastHelper.showSuccess('${jsonData['message']}');
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } catch (e, stackTrace) {
      debugPrint("Exception: $e");
      debugPrint("StackTrace: $stackTrace");
      ToastHelper.showError('حدث خطأ أثناء التحديث');
    } finally {
      _passengersLoading = false;
      notifyListeners();
    }
  }

  Future<ApiResponse> deletePassenger(
    context, {
    required id,
    reservationsId,
  }) async {
    _removePassengersLoading = true;
    notifyListeners();

    // Fetching input values

    ApiResponse responseModel = await repositoryInterface.deletePassenger(id);
    try {
      if (responseModel.response != null &&
          responseModel.response?.statusCode == 200) {
        _removePassengersLoading = false;
        final data = responseModel.response?.data;
        if (data['status'] == 200) {
          FlutterToast.showToast('${data['message']}', type: ToastType.success);
          Navigator.pop(context);
          getPassenger(context);
          Provider.of<BookingController>(
            context,
            listen: false,
          ).fetchOneReservations(context, id: reservationsId);
        }
      } else {
        FlutterToast.showToast(
          '${responseModel.response?.data['message']}',
          type: ToastType.warning,
        );
        _removePassengersLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(responseModel);
    }

    _removePassengersLoading = false;
    notifyListeners();
    return responseModel;
  }
}
