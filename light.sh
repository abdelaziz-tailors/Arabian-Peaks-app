#!/bin/bash

# Path to the Dart file where you want to add the theme code (e.g., themes/light_theme.dart)
THEME_FILE="lib/core/themes/light_theme.dart"

# The light theme code to add
LIGHT_THEME_CODE="
import 'package:flutter/material.dart';

ThemeData light({Color? primaryColor, Color? secondaryColor}) => ThemeData(
  fontFamily: 'TitilliumWeb',
  primaryColor: primaryColor ?? const Color(0xFF1455AC),
  brightness: Brightness.light,
  highlightColor: Colors.white,
  hintColor: const Color(0xFF9E9E9E),
  splashColor: Colors.transparent,
  colorScheme: ColorScheme.light(
    primary: const Color(0xFF1455AC),
    secondary: const Color(0xFF004C8E),
    tertiary: const Color(0xFFF9D4A8),
    tertiaryContainer: const Color(0xFFADC9F3),
    onTertiaryContainer: const Color(0xFF33AF74),
    onPrimary: const Color(0xFF7FBBFF),
    surface: const Color(0xFFF4F8FF),
    onSecondary: secondaryColor ?? const Color(0xFFF88030),
    error: const Color(0xFFFF5555),
    onSecondaryContainer: const Color(0xFFF3F9FF),
    outline: const Color(0xff2C66B4),
    onTertiary: const Color(0xFFE9F3FF),
    primaryContainer: const Color(0xFF9AECC6),
    secondaryContainer: const Color(0xFFF2F2F2),
  ),
  pageTransitionsTheme: const PageTransitionsTheme(builders: {
    TargetPlatform.android: CupertinoPageTransitionsBuilder(),
    TargetPlatform.iOS: ZoomPageTransitionsBuilder(),
    TargetPlatform.fuchsia: ZoomPageTransitionsBuilder(),
  }),
);
"

# Check if the directory exists
if [ ! -d "$(dirname "$THEME_FILE")" ]; then
  # Create the directory if it doesn't exist
  echo "Directory does not exist, creating directory..."
  mkdir -p "$(dirname "$THEME_FILE")"
fi

# Check if the file exists
if [ -f "$THEME_FILE" ]; then
  # Append the light theme code to the file
  echo "$LIGHT_THEME_CODE" >> "$THEME_FILE"
  echo "Light theme code has been added to $THEME_FILE"
else
  # Create the file and add the theme code
  echo "$LIGHT_THEME_CODE" > "$THEME_FILE"
  echo "File $THEME_FILE has been created and the light theme code has been added."
fi
