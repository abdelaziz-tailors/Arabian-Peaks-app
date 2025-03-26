import 'package:arabian_peaks_app/data/models/api_response.dart';
import 'package:dio/dio.dart';

import '../../../../data/datasource/remote/dio/dio_client.dart';
import '../../../../data/datasource/remote/exception/api_error_handler.dart';
import 'home_repo_interface.dart';

abstract class HomeRepository implements HomeRepositoryInterface {
  final DioClient? dioClient;

  HomeRepository({required this.dioClient});

  @override
  Future<ApiResponse> getData() async {
    try {
      Response response = await dioClient!.get('supervisor/getAuthCategory');
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
}