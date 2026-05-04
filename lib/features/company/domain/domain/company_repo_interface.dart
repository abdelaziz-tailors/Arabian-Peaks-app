import 'package:arabian_peaks_app/core/interfaces/repo_interface.dart';

import '../../../../core/data/models/api_response.dart';
import '../models/region_model.dart';

abstract class CompanyRepositoryInterface implements RepositoryInterface {
  Future<void> fetchAndSaveRegions();
  Future<ApiResponse> getMyCompany();
  List<RegionModel> getAllRegions();
  List<RegionModel> searchRegions(String query);
}
