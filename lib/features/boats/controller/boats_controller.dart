import 'package:arabian_peaks_app/features/boats/domain/domain/boats_repo_interface.dart';
import 'package:flutter/material.dart';
import '../../../core/data/models/api_response.dart';
import '../../../core/helpers/utils/api_checker.dart';
import '../domain/models/all_boat_model.dart';
import '../domain/models/best_boats_model.dart';
import '../domain/models/recommended_boats.dart';

class BoatsController with ChangeNotifier {
  BoatsRepositoryInterface boatsRepositoryInterface;

  BoatsController({required this.boatsRepositoryInterface});

  // ---------------------------- Variables ---------------------------- //

  // ---------------------------- Setters ---------------------------- //

  bool _isLoading = false;
  AllBoatModel? _allBoatModel;
  BestBoatsModel? _bestBoatsModel;
  RecommendedBoatsModel? _recommendedBoatsModel;

  // ---------------------------- Getters ---------------------------- //

  bool get isLoading => _isLoading;
  AllBoatModel? get allBoatModel => _allBoatModel;
  BestBoatsModel? get bestBoatsModel => _bestBoatsModel;
  RecommendedBoatsModel? get recommendedBoatsModel => _recommendedBoatsModel;
  // ---------------------------- Fetch Data Methods ---------------------------- //

  Future<void> fetchAllBoats() async {
    _isLoading = true;
    notifyListeners();
    ApiResponse apiResponse = await boatsRepositoryInterface.getAllBoats();
    _isLoading = false;
    if (apiResponse.response != null &&
        apiResponse.response!.statusCode == 200) {
      _allBoatModel = AllBoatModel.fromJson(apiResponse.response!.data);

      notifyListeners();
    } else {
      ApiChecker.checkApi(apiResponse);
    }
    notifyListeners();
  }

  Future<void> fetchBestBoats() async {
    _isLoading = true;
    notifyListeners();
    ApiResponse apiResponse = await boatsRepositoryInterface.getBestBoats();
    _isLoading = false;
    if (apiResponse.response != null &&
        apiResponse.response!.statusCode == 200) {
      _bestBoatsModel = BestBoatsModel.fromJson(apiResponse.response!.data);

      notifyListeners();
    } else {
      ApiChecker.checkApi(apiResponse);
    }
    notifyListeners();
  }

  Future<void> fetchRecommendedBoats() async {
    _isLoading = true;
    notifyListeners();
    ApiResponse apiResponse =
        await boatsRepositoryInterface.getRecommendedBoats();
    _isLoading = false;
    if (apiResponse.response != null &&
        apiResponse.response!.statusCode == 200) {
      _recommendedBoatsModel = RecommendedBoatsModel.fromJson(
        apiResponse.response!.data,
      );

      notifyListeners();
    } else {
      ApiChecker.checkApi(apiResponse);
    }
    notifyListeners();
  }
}
