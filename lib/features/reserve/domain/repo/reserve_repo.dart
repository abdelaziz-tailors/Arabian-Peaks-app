import 'package:arabian_peaks_app/features/reserve/domain/repo/reserve_repo_interface.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';

class ReserveRepository implements ReserveRepositoryInterface {
  final DioClient? dioClient;
  ReserveRepository({required this.dioClient});

  @override
  Future<ApiResponse> fetchRegions(boatId) async {
    try {
      Response response = await dioClient!.get(
          AppConstants.kRegionsURL,
          queryParameters: {
            'travelling_boat_id': boatId,
          }
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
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
  Future<ApiResponse> createReservation(data) async {
    try {
      Response response = await dioClient!.post(
          AppConstants.kReservations,
          data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse>updateReservation(reservationId,data) async {
    try {
      Response response = await dioClient!.put(
          '${AppConstants.kReservations}/$reservationId',
          data:data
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
