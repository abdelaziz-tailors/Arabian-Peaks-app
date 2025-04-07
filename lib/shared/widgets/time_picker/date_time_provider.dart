import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeProvider with ChangeNotifier {
  DateTime? _checkIn;
  DateTime? _checkOut;
  String _hoursDifference = "0";

  DateTime? get checkIn => _checkIn;
  DateTime? get checkOut => _checkOut;
  String get hoursDifference => _hoursDifference;

  set checkIn(DateTime? value) {
    _checkIn = value;
    notifyListeners();
  }

  set checkOut(DateTime? value) {
    _checkOut = value;
    _calculateHours();
    notifyListeners();
  }

  set hoursDifference(String value) {
    _hoursDifference = value;
    notifyListeners();
  }

  void _calculateHours() {
    if (_checkIn != null && _checkOut != null) {
      final difference = _checkOut!.difference(_checkIn!).inHours;
      _hoursDifference = difference.toString();
      notifyListeners();
    }
  }

  void updateCheckIn(DateTime selectedDateTime) {
    _checkIn = selectedDateTime;
    notifyListeners();
  }

  void updateCheckOut(DateTime selectedDateTime) {
    _checkOut = selectedDateTime;
    _calculateHours();
    notifyListeners();
  }
}
