import '../../../../core/data/models/api_response.dart';
import '../models/region_model.dart';

abstract class CompanyServiceInterface {
  Future<void> fetchAndSaveRegions();
  List<RegionModel> getAllRegions();
  Future<ApiResponse> getMyCompany();
  List<RegionModel> searchRegions(String query);
}
