import 'package:arabian_peaks_app/features/boat_details/domain/models/get_boat_details_model.dart';
import 'package:flutter/material.dart';
import '../../../core/helpers/utils/api_checker.dart';
import '../domain/domain/boat_details_repo_interface.dart';

class BoatDetailsController with ChangeNotifier {
  final BoatDetailsRepositoryInterface repositoryInterface;

  BoatDetailsController({required this.repositoryInterface});


  bool _isLoading = false;

  bool get isLoading => _isLoading;

  GetBoatDetailsModel? _getBoatDetailsModel ;

  GetBoatDetailsModel? get getBoatDetailsModel => _getBoatDetailsModel;



  Future<void> fetchBoatDetails(BuildContext context, {required int id}) async {
    _isLoading = true;

    final response = await repositoryInterface.fetchBoatDetails(id);
    if (response.response != null && response.response?.statusCode == 200) {
      if (response.response!.data['status'] == 200) {
        _getBoatDetailsModel =
            GetBoatDetailsModel.fromJson(response.response!.data);
      }  else {}
    } else {
      ApiChecker.checkApi(response);
    }

    _isLoading = false;
    notifyListeners();
  }

}
