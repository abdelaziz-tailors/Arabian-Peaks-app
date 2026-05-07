import 'package:arabian_peaks_app/features/booking/domain/domain/booking_repo_interface.dart';
import 'package:flutter/material.dart';
import '../../../core/data/models/api_response.dart';
import '../../../core/helpers/utils/toast_helper.dart';
import '../../passenger/domain/models/passenger_details_model.dart';
import '../domain/models/booking_reservation_details_model.dart';
import '../domain/models/booking_reservation_model.dart';

class BookingController with ChangeNotifier {
  final BookingRepositoryInterface repositoryInterface;

  BookingController({required this.repositoryInterface});

  TextEditingController reviewController = TextEditingController();

  // ---------------------- Setters ---------------------- //

  bool _isLoading = false;
  bool _reservationStatusIsLoading = false;

  BookingReservationModel? _bookingReservationModel;
  BookingReservationDetailsModel? _bookingReservationDetailsModel;
  PassengerDetailsModel? _passengerDetailsModel;

  // ---------------------- Getters ---------------------- //

  bool get isLoading => _isLoading;
  bool get reservationStatusIsLoading => _reservationStatusIsLoading;

  BookingReservationModel? get bookingReservationModel =>
      _bookingReservationModel;

  BookingReservationDetailsModel? get bookingReservationDetailsModel =>
      _bookingReservationDetailsModel;

  PassengerDetailsModel? get passengerDetailsModel => _passengerDetailsModel;

  Future<void> fetchReservations(
    BuildContext context, {
    required status,
  }) async {
    _isLoading = true;
    final response = await repositoryInterface.getReservationRepo(status);
    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;
      _bookingReservationModel = BookingReservationModel.fromJson(
        response.response!.data,
      );
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCompanyReservations(BuildContext context) async {
    _isLoading = true;
    final response = await repositoryInterface.getCompanyReservationRepo();
    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;
      _bookingReservationModel = BookingReservationModel.fromJson(
        response.response!.data,
      );
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchOneReservations(BuildContext context, {required id}) async {
    _isLoading = true;

    final response = await repositoryInterface.getOneReservationBoat(id);
    if (response.response != null && response.response?.statusCode == 200) {
      if (response.response!.data['status'] == 200) {
        _bookingReservationDetailsModel =
            BookingReservationDetailsModel.fromJson(response.response!.data);
        _passengerDetailsModel?.data?.add(
          response.response!.data['data']['passengers'],
        );
      }
    } else {
      _isLoading = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  int selectedRating = 0;

  void setRating(int rating) {
    selectedRating = rating;
    notifyListeners();
  }

  Future<void> rateBoat(BuildContext context, {required int id}) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse response = await repositoryInterface.rateBoat(id, {
      "review": reviewController.text,
      "rating": selectedRating,
    });
    try {
      if (response.response != null && response.response?.statusCode == 200) {
        _isLoading = false;
        if (response.response!.data['status'] == 200) {
          ToastHelper.showSuccess(response.response!.data['message']);
          reviewController.clear();
          if (context.mounted) Navigator.pop(context);
        } else {
          ToastHelper.showWarning(response.response!.data['message']);
        }
      }
    } catch (e) {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> changeReservationStatus(
    BuildContext context, {
    required int id,
    required String status,
    String? reason,
  }) async {
    _reservationStatusIsLoading = true;
    notifyListeners();
    ApiResponse response = await repositoryInterface.changeReservationStatus(
      id: id,
      status: status,
      reason: reason,
    );
    try {
      if (response.response != null && response.response?.statusCode == 200) {
        _reservationStatusIsLoading = false;
        if (response.response!.data['status'] == 200 && context.mounted) {
          ToastHelper.showSuccess(response.response!.data['message']);

          fetchCompanyReservations(context);
        } else {
          ToastHelper.showWarning(response.response!.data['message']);
        }
      }
    } catch (e) {
      _reservationStatusIsLoading = false;
    }
    _reservationStatusIsLoading = false;
    notifyListeners();
  }

  // Personal Or Company Bookings
  int currentMainTab = 0;
  setMainTab(int index) {
    if (index == currentMainTab) return;
    currentMainTab = index;
    notifyListeners();
  }

  var formKey = GlobalKey<FormState>();
  TextEditingController reasonController = TextEditingController();
  validateToCancelReservation(BuildContext context, int id) {
    if (formKey.currentState!.validate()) {
      Navigator.pop(context);
      changeReservationStatus(
        context,
        id: id,
        status: 'cancelled',
        reason: reasonController.text.trim(),
      );
    }
  }
}
