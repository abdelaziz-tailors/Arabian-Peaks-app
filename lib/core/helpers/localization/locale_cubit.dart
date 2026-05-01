import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('en')) {
    _loadLocale();
  }

  static LocaleCubit get(context) => BlocProvider.of(context);

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final localeCode = prefs.getString('locale');
    if (localeCode != null) {
      emit(Locale(localeCode));
    } else {
      final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
      emit(deviceLocale);
    }
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale.languageCode);
    emit(locale);
  }

  void toEnglish() => setLocale(const Locale('en'));

  void toArabic() => setLocale(const Locale('ar'));
}
