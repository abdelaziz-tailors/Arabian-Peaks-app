#!/bin/bash

# Path to your Flutter project (adjust if needed)
PROJECT_DIR="."

# Path where the localization files will be stored (e.g., lib/helpers)
LIB_DIR="lib/helpers"

# File path for AppLocalization Dart file
LOCALE_FILE="lib/localization/app_localization.dart"

# Check if the lib/helpers directory exists, create it if it doesn't
if [ ! -d "$LIB_DIR" ]; then
  mkdir -p "$LIB_DIR"
fi

# Create the localization Dart file if it doesn't exist
if [ ! -f "$LOCALE_FILE" ]; then
  touch "$LOCALE_FILE"
  echo "Creating $LOCALE_FILE"
fi

# Add the AppLocalization class code to the file
cat <<EOL > "$LOCALE_FILE"
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import '../core/helpers/utils/app_constants.dart';

class AppLocalization {
  AppLocalization(this.locale);

  final Locale locale;

  static AppLocalization? of(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization);
  }

  late Map<String, String> _localizedValues;

  Future<void> load() async {
    String jsonStringValues = await rootBundle.loadString('assets/language/${locale.languageCode}.json');
    Map<String, dynamic> mappedJson = json.decode(jsonStringValues);
    _localizedValues = mappedJson.map((key, value) => MapEntry(key, value.toString()));
  }

  String? translate(String? key) {
    throwIf(_localizedValues[key] == null, 'key [$key] is missing');
    return _localizedValues[key!];
  }

  static const LocalizationsDelegate<AppLocalization> delegate = _DemoLocalizationsDelegate();
}

class _DemoLocalizationsDelegate extends LocalizationsDelegate<AppLocalization> {
  const _DemoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    List<String?> languageString = [];
    for (var language in AppConstants.languages) {
      languageString.add(language.languageCode);
    }
    return languageString.contains(locale.languageCode);
  }

  @override
  Future<AppLocalization> load(Locale locale) async {
    AppLocalization localization = AppLocalization(locale);
    await localization.load();
    return localization;
  }

  @override
  bool shouldReload(LocalizationsDelegate<AppLocalization> old) => false;
}
EOL

echo "AppLocalization class added to $LOCALE_FILE"
