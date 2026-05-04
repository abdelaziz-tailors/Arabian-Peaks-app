import 'notification_service_interface.dart';
import '../domain/notification_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class NotificationService implements NotificationServiceInterface {
  final NotificationRepositoryInterface repository;

  NotificationService({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
  @override
  Future<ApiResponse> markAsRead() async {
    return repository.markAsRead();
  }
}
