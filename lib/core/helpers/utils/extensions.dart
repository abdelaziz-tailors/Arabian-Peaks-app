import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/localization/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension MediaQueryValues on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this)!;
  String get language => Localizations.localeOf(this).languageCode;
  bool get isArabic => language == 'ar';
}

extension StringExtension on String? {
  bool isNullOrEmpty() => this == null || this == "";

  String numTr() {
    final isArabic = navigatorKey.currentContext!.isArabic;

    // 1. تنظيف الرقم: إذا كان يحتوي على .000 أو ما شابه
    String value = this ?? '';

    if (value.contains('.')) {
      // نستخدم Regex للتأكد أن ما بعد العلامة العشرية هو أصفار فقط حتى نهاية النص
      // وإذا كان كذلك، نقوم بحذف العلامة والأصفار
      value = value.replaceAll(RegExp(r'\.0+$'), '');

      // ملاحظة: إذا كان الرقم مثلاً 10.50 سيبقى كما هو 10.50
      // لأن الـ Regex يمسح الأصفار التي تتبع العلامة مباشرة ولا يوجد بعدها أرقام أخرى
    }

    if (!isArabic) {
      return value;
    }

    final arabicNumbers = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    value = value.replaceAll('%', '٪');
    return value
        .replaceAllMapped(
          RegExp(r'\d'),
          (match) => arabicNumbers[int.parse(match[0]!)],
        )
        .replaceAll(',', '،');
  }
}
