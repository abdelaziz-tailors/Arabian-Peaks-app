import 'package:arabian_peaks_app/main.dart';
import 'package:flutter/material.dart';
import 'app_localization.dart';

String? getTranslated(String? key, BuildContext context) {
  return AppLocalization.of(context)!.translate(key);
}