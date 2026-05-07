import 'dart:async';
import 'package:arabian_peaks_app/core/helpers/utils/internet_connection_screen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../../../app/main.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _subscription;
  bool _isDialogShown = false;

  // تهيئة الاشتراك
  void initialize() {
    _subscription = _connectivity.onConnectivityChanged.listen((
      ConnectivityResult result,
    ) {
      bool hasConnection = result != ConnectivityResult.none;

      if (!hasConnection && !_isDialogShown) {
        _isDialogShown = true;
        _showNoConnectionScreen();
      } else if (hasConnection && _isDialogShown) {
        _isDialogShown = false;
        _popNoConnectionScreen();
      }
    });
  }

  // إظهار شاشة الاتصال المفقود
  void _showNoConnectionScreen() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      debugPrint("No internet connection, showing the screen...");
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const InternetConnectionScreen(),
          fullscreenDialog: true,
        ),
      );
    } else {
      debugPrint("Navigator context is null, can't show the screen.");
    }
  }

  void _popNoConnectionScreen() {
    final context = navigatorKey.currentContext;
    if (context != null && Navigator.of(context).canPop()) {
      debugPrint("Internet restored, popping the connection screen.");
      Navigator.of(context).pop();
    }
  }

  // التحقق من الاتصال في لحظة معينة
  Future<bool> checkConnection() async {
    ConnectivityResult result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  // إغلاق الاشتراك عند الانتهاء
  void dispose() {
    _subscription?.cancel();
  }
}

// يمكنك استدعاء هذه الدالة من مكان ما للتحقق من الاتصال في وقت معين
void checkInternetConnection(BuildContext context) async {
  bool isConnected = await ConnectivityService().checkConnection();
  if (!isConnected) {
    Navigator.push(
      Get.context!,
      MaterialPageRoute(builder: (context) => InternetConnectionScreen()),
    );
  }
}
