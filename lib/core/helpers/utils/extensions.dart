import 'package:arabian_peaks_app/core/helpers/localization/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension MediaQueryValues on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this)!;
  String get language => Localizations.localeOf(this).languageCode;
  bool get isArabic => language == 'ar';
}

extension StringExtension on String? {
  bool isNullOrEmpty() => this == null || this == "";
}
