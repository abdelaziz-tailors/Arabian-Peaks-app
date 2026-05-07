import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityController with ChangeNotifier {
  bool _isConnected = true;

  bool get isConnected => _isConnected;

  void checkConnectivity() async {
    var result = await Connectivity().checkConnectivity();
    _isConnected = (result != ConnectivityResult.none);
    notifyListeners();
  }

  void initialize() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      _isConnected = (result != ConnectivityResult.none);
      notifyListeners();
    });
  }
}
