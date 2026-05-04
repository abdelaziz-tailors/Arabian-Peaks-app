import '../../../../core/data/models/api_response.dart';

abstract class NotificationRepositoryInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> markAsRead();
}
