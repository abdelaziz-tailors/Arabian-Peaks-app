import 'package:arabian_peaks_app/core/helpers/utils/api_checker.dart';
import 'package:flutter/material.dart';
import '../../../app/main.dart';
import '../../../core/helpers/utils/flutter_toast.dart';
import '../../passenger/screens/add_passengers_screen.dart';
import '../domain/models/regions_model.dart';
import '../domain/repo/reserve_repo_interface.dart';

class ReserveController with ChangeNotifier {
  final ReserveRepositoryInterface repositoryInterface;

  ReserveController({required this.repositoryInterface});

  /// Text Controllers

  TextEditingController boatNameController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController hoursController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController locationIdController = TextEditingController();
  TextEditingController portController = TextEditingController();
  TextEditingController passengersCountController = TextEditingController();
  @override
  void dispose() {
    boatNameController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    hoursController.dispose();
    locationController.dispose();
    portController.dispose();
    passengersCountController.dispose();
    super.dispose();
  }

  /// Setters
  bool _isLoading = false;
  bool _reserveLoading = false;
  String? _selectedCountry;
  RegionsModel? _regionsModel;

  /// Getters
  bool get isLoading => _isLoading;
  bool get reserveLoading => _reserveLoading;
  String? get selectedCountry => _selectedCountry;
  RegionsModel? get regionsModel => _regionsModel;

  /// Variables
  String? reservationId;

  Future<void> fetchRegions({boatId}) async {
    _isLoading = true;
    try {
      final response = await repositoryInterface.fetchRegions(boatId);
      if (response.response != null && response.response?.statusCode == 200) {
        _regionsModel = RegionsModel.fromJson(response.response!.data);
        _isLoading = false;
      } else {
        ApiChecker.checkApi(response);
      }
    } catch (e) {
      _isLoading = false;
    }
    notifyListeners();
  }

  set selectedCountry(String? value) {
    _selectedCountry = value;
    notifyListeners();
  }

  Future<void> createReservation(context, {required String boatId}) async {
    _reserveLoading = true;
    notifyListeners();
    final response = await repositoryInterface.createReservation({
      'boatId': boatId,
      'boatName': boatNameController.text,
      'startTime': startTimeController.text,
      'endTime': endTimeController.text,
      'passengersCount': passengersCountController.text,
      'locationId': locationIdController.text,
      "port": portController.text,
    });
    try {
      if (response.response != null && response.response?.statusCode == 200) {
        _reserveLoading = false;
        if (response.response!.data['status'] == 200) {
          reservationId = '${response.response?.data['data']['id']}';
          final int passengersCount =
              int.tryParse(passengersCountController.text.trim()) ?? 0;
          prefs?.setString(
            'reservationId',
            '${response.response?.data['data']['id']}',
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      AddPassengerScreen(passengersCount: passengersCount),
            ),
            (route) => false,
          );
          _reserveLoading = false;
          boatNameController.clear();
          startTimeController.clear();
          endTimeController.clear();
          hoursController.clear();
          locationController.clear();
          portController.clear();
          passengersCountController.clear();
          notifyListeners();
          FlutterToast.showToast(
            '${response.response?.data['message']}',
            type: ToastType.success,
          );
        } else {
          _reserveLoading = false;
          notifyListeners();
          FlutterToast.showToast(
            '${response.response?.data['message']}',
            type: ToastType.warning,
          );
        }
      } else {
        _reserveLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(response);
    }
    _reserveLoading = false;
    notifyListeners();
  }

  Future<void> updateReservation(
    context, {
    required String reservationId,
    required String boatId,
  }) async {
    _reserveLoading = true;
    notifyListeners();
    final response = await repositoryInterface
        .updateReservation(reservationId, {
          'boatId': boatId,
          'startTime': startTimeController.text,
          'endTime': endTimeController.text,
          'passengersCount': passengersCountController.text,
          'locationId': locationIdController.text,
        });
    try {
      if (response.response != null && response.response?.statusCode == 200) {
        _reserveLoading = false;
        if (response.response!.data['status'] == 200) {
          _reserveLoading = false;
          notifyListeners();
          reservationId = '${response.response?.data['data']['id']}';
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder:
                  (context) => AddPassengerScreen(
                    passengersCount: int.parse(
                      passengersCountController.text.trim(),
                    ),
                  ),
            ),
            (route) => false,
          );
          _reserveLoading = false;
          FlutterToast.showToast(
            '${response.response?.data['message']}',
            type: ToastType.success,
          );
        } else {
          _reserveLoading = false;
          notifyListeners();
          FlutterToast.showToast(
            '${response.response?.data['message']}',
            type: ToastType.warning,
          );
        }
      } else {
        _reserveLoading = false;
      }
    } catch (e) {
      ApiChecker.checkApi(response);
    }
    _reserveLoading = false;
    notifyListeners();
  }
}
