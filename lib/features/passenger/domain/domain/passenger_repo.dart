import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import '../../../../app/main.dart';
import 'passenger_repo_interface.dart';

class PassengerRepository implements PassengerRepositoryInterface {
  final DioClient? dioClient;
  PassengerRepository({required this.dioClient});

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
  Future<ApiResponse> getPassengers() async {
    try {
      final response = await dioClient!.get(
        "${AppConstants.kReservations}/${prefs?.getString('reservationId')}/${AppConstants.kCreatePassengers}",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> deletePassenger(id) async {
    try {
      Response response = await dioClient!.delete(
        "${AppConstants.kCreatePassengerPartTwoURL}/$id",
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
