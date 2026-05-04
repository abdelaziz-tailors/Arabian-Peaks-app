import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'boats_repo_interface.dart';

class BoatsRepository implements BoatsRepositoryInterface {
  final DioClient? dioClient;
  BoatsRepository({required this.dioClient});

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
  Future<ApiResponse> getAllBoats() async {
    try {
      final response = await dioClient!.get(AppConstants.kBoatsURL);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> getBestBoats() async {
    try {
      final response = await dioClient!.get(AppConstants.kBestBoats);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> getRecommendedBoats() async {
    try {
      final response = await dioClient!.get(AppConstants.kRecommendedBoats);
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
