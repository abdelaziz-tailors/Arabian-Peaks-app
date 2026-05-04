import '../../../../core/data/models/api_response.dart';

abstract class WishlistServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> getWishlistRepo();
  Future<ApiResponse> wishlistToggle(id);
}
