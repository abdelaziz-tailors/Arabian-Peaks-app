import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'booking_repo_interface.dart';

class BookingRepository implements BookingRepositoryInterface {
  final DioClient? dioClient;

  BookingRepository({required this.dioClient});

  @override
  Future<ApiResponse> fetchData() async {
    try {
      Response response = await dioClient!.get('');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> getOneReservationBoat(id) async {
    try {
      final response = await dioClient!.get(
        "${AppConstants.kReservations}/$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> getReservationRepo(status) async {
    try {
      Response response = await dioClient!.get(
        "${AppConstants.kReservations}?status=$status", // Pass status as query parameter
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> getCompanyReservationRepo() async {
    try {
      Response response = await dioClient!.get(
        AppConstants.kReservations, // Pass status as query parameter
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> rateBoat(id, data) async {
    try {
      Response response = await dioClient!.post(
        "${AppConstants.kBoatsURL}/$id/${AppConstants.kRate}",
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }



  @override
  Future<ApiResponse> changeReservationStatus({
    required int id,
    required String status, String? reason
  }) async {
    try {
      Response response = await dioClient!.put(
        AppConstants.kUpdateReservationStatus,
        data: {
          "id": id,
          "status": status,
          'cancel_reason': reason
        },
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future add(value) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future get(String id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset = 1}) {
    // TODO: implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int id) {
    // TODO: implement update
    throw UnimplementedError();
  }
}
