import 'package:arabian_peaks_app/features/notification/domain/models/model.dart';
import 'package:flutter/material.dart';
import '../domain/domain/notification_repo_interface.dart';


class NotificationController with ChangeNotifier {
  final NotificationRepositoryInterface repositoryInterface;

  NotificationController({required this.repositoryInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  NotificationModel? _notificationModel ;
  NotificationModel? get notificationModel => _notificationModel;

  Future<void> fetchNotification(BuildContext context) async {
    _isLoading = true;
    final response = await repositoryInterface.fetchData();
    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;
      _notificationModel = NotificationModel.fromJson(response.response!.data);
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
  }
}
