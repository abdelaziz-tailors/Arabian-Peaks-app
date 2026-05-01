import 'package:arabian_peaks_app/features/notification/domain/models/model.dart';
import 'package:arabian_peaks_app/core/helpers/utils/flutter_toast.dart';
import 'package:flutter/material.dart';
import '../domain/domain/notification_repo_interface.dart';

class NotificationController with ChangeNotifier {
  final NotificationRepositoryInterface repositoryInterface;

  NotificationController({required this.repositoryInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  NotificationModel? _notificationModel;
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

  Future<void> markAsRead(BuildContext context) async {
    _isLoading = true;
    final response = await repositoryInterface.markAsRead();
    if (response.response != null && response.response?.statusCode == 200) {
      _isLoading = false;
      if (context.mounted) fetchNotification(context);
      FlutterToast.showToast('${response.response?.data['message']}');
    } else {
      _isLoading = false;
    }
    _isLoading = false;
    notifyListeners();
  }
}
