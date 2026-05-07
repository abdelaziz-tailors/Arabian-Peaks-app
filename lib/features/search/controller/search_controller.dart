import 'package:flutter/material.dart';
import '../../../core/data/models/api_response.dart';
import '../../../core/helpers/utils/api_checker.dart';
import '../../boats/domain/models/all_boat_model.dart';
import '../domain/domain/search_repo_interface.dart';

class SearchResultsController with ChangeNotifier {
  SearchRepositoryInterface searchRepositoryInterface;

  SearchResultsController({required this.searchRepositoryInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  AllBoatModel? _allBoatModel;
  AllBoatModel? get allBoatModel => _allBoatModel;
  final List<AllBoatData> _searchResults = [];
  List<AllBoatData> get searchResults => _searchResults;
  bool emptyData = false;

  Future<void> fetchSearchResults(
    BuildContext context, {
    String? name,
    String? location,
    String? passengersCapacity,
  }) async {
    _isLoading = true;
    notifyListeners();
    ApiResponse apiResponse = await searchRepositoryInterface.searchBoats({
      'name': name,
      'location_id': location,
      'passengers_capacity': passengersCapacity,
    });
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
}
