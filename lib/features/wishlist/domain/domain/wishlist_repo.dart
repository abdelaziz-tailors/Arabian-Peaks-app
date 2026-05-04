import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import '../../../../core/helpers/utils/app_constants.dart';
import 'wishlist_repo_interface.dart';

class WishlistRepository implements WishlistRepositoryInterface {
  final DioClient? dioClient;
  WishlistRepository({required this.dioClient});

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
  Future<ApiResponse> getWishlistRepo() async {
    try {
      final response = await dioClient!.get(
        AppConstants.kWishListURL,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<ApiResponse> wishlistToggle(id) async {
    try {
      final response = await dioClient!.post(
          '${AppConstants.kBoatsURL}/$id/wishlist/toggle'
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
}
