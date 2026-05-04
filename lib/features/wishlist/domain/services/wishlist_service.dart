import 'wishlist_service_interface.dart';
import '../domain/wishlist_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class WishlistService implements WishlistServiceInterface {
  final WishlistRepositoryInterface repository;

  WishlistService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> getWishlistRepo() async {
    return repository.getWishlistRepo();
  }
  @override
  Future<ApiResponse> wishlistToggle(id) async {
    return repository.wishlistToggle(id);
  }
}
