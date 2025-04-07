import 'package:arabian_peaks_app/features/boats/controller/boats_controller.dart';
import 'package:arabian_peaks_app/shared/widgets/show_custom_snakbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/api_response.dart';
import '../../../helpers/api_checker.dart';
import '../domain/domain/wishlist_repo_interface.dart';
import '../domain/models/wishlist_model.dart';

class WishlistController with ChangeNotifier {
  final WishlistRepositoryInterface wishlistRepositoryInterface;

  WishlistController({required this.wishlistRepositoryInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;
WishlistModel? _wishlistModel ;
WishlistModel? get wishlistModel => _wishlistModel;

  Future<void> getWishList() async {
    _isLoading = true;
    notifyListeners();
    ApiResponse apiResponse = await wishlistRepositoryInterface.getWishlistRepo();
    _isLoading = false;
    if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
      _wishlistModel = WishlistModel.fromJson(apiResponse.response!.data);

      notifyListeners();
    } else {
      ApiChecker.checkApi(apiResponse);
    }
    notifyListeners();
  }

  Future<void> wishlistToggle(context,boat) async {
    _isLoading = true;
    notifyListeners();

    // تحديث محلي للحالة مباشرة
    final previousState = boat.isFavourite!;
    boat.isFavourite = !boat.isFavourite;
    notifyListeners();

    final response = await wishlistRepositoryInterface.wishlistToggle(boat.id);

    if (response.response != null && response.response?.statusCode == 200) {
      if (response.response!.data['status'] == 201) {
        showCustomSnackBar('${response.response!.data['message']}', context);
        getWishList();
        Provider.of<BoatsController>(context,listen: false).fetchAllBoats();
        Provider.of<BoatsController>(context,listen: false).fetchBestBoats();
        Provider.of<BoatsController>(context,listen: false).fetchRecommendedBoats();

      }else if(response.response!.data['status'] == 204){
        showCustomSnackBar('${response.response!.data['message']}',isError: true, context);
        getWishList();
        Provider.of<BoatsController>(context,listen: false).fetchAllBoats();
        Provider.of<BoatsController>(context,listen: false).fetchBestBoats();
        Provider.of<BoatsController>(context,listen: false).fetchRecommendedBoats();

      }else{
        ApiChecker.checkApi(response);
      }
    } else {
     boat.isFavourite = previousState;
      notifyListeners();
    }

    _isLoading = false;
  }

}
