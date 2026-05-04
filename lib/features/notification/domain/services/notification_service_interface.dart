import '../../../../core/data/models/api_response.dart';

abstract class NotificationServiceInterface {
  Future<ApiResponse> fetchData();
  Future<ApiResponse> markAsRead();
}
