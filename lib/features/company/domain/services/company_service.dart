import 'package:arabian_peaks_app/features/company/domain/models/region_model.dart';

import 'company_service_interface.dart';
import '../domain/company_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class CompanyService implements CompanyServiceInterface {
  final CompanyRepositoryInterface repository;

  CompanyService({required this.repository});

  @override
  Future<void> fetchAndSaveRegions() async {
    return repository.fetchAndSaveRegions();
  }
  @override
  Future<ApiResponse> getMyCompany() async {
    return repository.getMyCompany();
  }

  @override
  List<RegionModel> getAllRegions() {
    return repository.getAllRegions();

  }

  @override
  List<RegionModel> searchRegions(String query) {
    return repository.searchRegions(query);

  }
}
