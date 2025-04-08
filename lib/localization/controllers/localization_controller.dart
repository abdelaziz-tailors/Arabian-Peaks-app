import 'package:arabian_peaks_app/main.dart';
import 'package:flutter/material.dart';
import '../../data/datasource/remote/dio/dio_client.dart';
import '../../utils/app_constants.dart';

class LocalizationController extends ChangeNotifier {
  final DioClient dioClient;
  LocalizationController({required this.dioClient}) {
    _loadCurrentLanguage();
  }
  Locale _locale = Locale(prefs?.getString('lang')??'en');
  bool _isLtr = true;
  int? _languageIndex;

  Locale get locale => _locale;
  bool get isLtr => _isLtr;
  int? get languageIndex => _languageIndex;

  void updateHeader(String lang) {
    var token = prefs?.getString('token');

    // التحديث في الـ dio
    dioClient.updateHeader(token, lang);
    notifyListeners();
  }


  void setLanguage(Locale locale, countryCode) {
    _locale = locale;
    _isLtr = _locale.languageCode != 'ar';
    for (int index = 0; index < AppConstants.languages.length; index++) {
      if (AppConstants.languages[index].languageCode == locale.languageCode) {
        _languageIndex = index;
        break;
      }
    }
    _saveLanguage(_locale);
    notifyListeners();
  }

  _loadCurrentLanguage() async {
    _locale = Locale(prefs?.getString('lang')??'en');
    _isLtr = _locale.languageCode != 'ar';
    for (int index = 0; index < AppConstants.languages.length; index++) {
      if (AppConstants.languages[index].languageCode == locale.languageCode) {
        _languageIndex = index;
        break;
      }
    }
    notifyListeners();
  }

  _saveLanguage(Locale locale) async {
    prefs!.setString(AppConstants.languageCode, locale.languageCode);
    prefs!.setString(AppConstants.countryCode, locale.countryCode ?? 'en');
    prefs!.setString(AppConstants.lang, locale.languageCode ?? 'en');
  }

  String? getCurrentLanguage() {
    return prefs!.getString(AppConstants.countryCode) ?? "US";
  }
}
