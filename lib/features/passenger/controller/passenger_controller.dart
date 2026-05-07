import 'dart:io';
import 'package:arabian_peaks_app/core/helpers/utils/di_container.dart';
import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:arabian_peaks_app/core/helpers/utils/api_checker.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/data/models/api_response.dart';
import '../../../app/main.dart';
import '../../../core/helpers/utils/flutter_toast.dart';
import '../../../core/helpers/utils/toast_helper.dart';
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

  Future<void> addPassengers(BuildContext context, int passengersCount) async {
    final dio = sl.get<Dio>();

    final reservationId = prefs?.getString('reservationId');
    final token = prefs?.getString('token') ?? '';

    _passengersLoading = true;
    notifyListeners();

    try {
      FormData formData = FormData.fromMap({
        'full_name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'national_id': nationalIdController.text,
        'national_id_expire_date': nationalExpiryController.text,
      });

      if (idCardFront != null &&
          File(idCardFront!).existsSync() &&
          idCardBack != null &&
          File(idCardBack!).existsSync()) {
        formData.files.addAll([
          MapEntry('id_card_front', await MultipartFile.fromFile(idCardFront!)),
          MapEntry('id_card_back', await MultipartFile.fromFile(idCardBack!)),
        ]);
      } else {
        ToastHelper.showError('صورة الهوية غير موجودة');
        _passengersLoading = false;
        notifyListeners();
        return;
      }

      final response = await dio.post(
        '${AppConstants.baseUrl}v1/reservations/$reservationId/passengers',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'lang': prefs?.getString('lang'),
          },
        ),
      );

      final jsonData = response.data;

      if (response.statusCode == 200 && jsonData['status'] == 200) {
        if (context.mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => PassengersDetails(
              passengersCount: passengersCount
            )),
            (route) => false,
          );
        }

        nationalExpiryController.clear();
        nationalIdController.clear();
        nameController.clear();
        emailController.clear();
        phoneController.clear();
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } on DioException catch (e) {
      ToastHelper.showError(
        e.response?.data['message'] ?? 'حدث خطأ أثناء الإرسال',
      );
    } finally {
      _passengersLoading = false;
      notifyListeners();
    }
  }

  Future<void> addFileToFormData({
    required FormData formData,
    required String fieldName,
    required String? pathOrUrl,
  }) async {
    if (pathOrUrl == null) return;

    if (pathOrUrl.startsWith('http')) {
      debugPrint('$fieldName is remote image, skipping upload');
    } else {
      final file = File(pathOrUrl);
      if (file.existsSync()) {
        formData.files.add(
          MapEntry(fieldName, await MultipartFile.fromFile(pathOrUrl)),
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
    required passengerId,
    reservationsId,
  }) async {
    final dio = sl.get<Dio>();
    final token = prefs?.getString('token') ?? '';

    _passengersLoading = true;
    notifyListeners();

    try {
      FormData formData = FormData.fromMap({
        'fullName': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'nationalId': nationalIdController.text,
        'nationalIdExpireDate': formatDateForServer(
          nationalExpiryController.text,
        ),
        '_method': 'PUT',
      });

      await addFileToFormData(
        formData: formData,
        fieldName: 'idCardFront',
        pathOrUrl: idCardFront,
      );

      await addFileToFormData(
        formData: formData,
        fieldName: 'idCardBack',
        pathOrUrl: idCardBack,
      );

      final response = await dio.post(
        '${AppConstants.baseUrl}v1/passengers/$passengerId',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
            AppConstants.dioLang: prefs?.getString('lang'),
          },
        ),
      );

      final jsonData = response.data;

      if (response.statusCode == 200 &&
          jsonData['status'] == 200 &&
          context.mounted) {
        Navigator.pop(context);
        await getPassenger(context);

        if (context.mounted) {
          Provider.of<BookingController>(
            context,
            listen: false,
          ).fetchOneReservations(context, id: reservationsId);
        }

        ToastHelper.showSuccess('${jsonData['message']}');
      } else {
        ToastHelper.showError(jsonData['message'] ?? 'حدث خطأ غير معروف');
      }
    } on DioException catch (e) {
      ToastHelper.showError(
        e.response?.data['message'] ?? 'حدث خطأ أثناء التحديث',
      );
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
