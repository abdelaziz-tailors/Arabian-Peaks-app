import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import 'boat_details_repo_interface.dart';

class BoatDetailsRepository implements BoatDetailsRepositoryInterface {
   DioClient? dioClient;
  BoatDetailsRepository({required this.dioClient});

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
  Future<ApiResponse> fetchBoatDetails(id) async {
      try {
        Response response = await dioClient!.get('${AppConstants.kBoatsURL}/$id');
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
}
