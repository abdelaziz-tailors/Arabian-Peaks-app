import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:flutter/material.dart';

class WordPluralize {
  static String pluralizeWord(
    BuildContext context, {
    required String arabicSingular,
    required String arabicDual,
    required String arabicPlural,
    required bool isFemaleWord,
    required String englishWord,
    String? englishPlural,
    required int count,
    bool showNumber = true,
  }) {
    final bool isArabic = context.isArabic;

    if (isArabic) {
      if (count == 0) return "لا ${isFemaleWord ? 'ت' : 'ي'}وجد $arabicPlural";
      if (count == 1) {
        return showNumber
            ? "$arabicSingular واحد${isFemaleWord ? 'ة' : ''}"
            : arabicSingular;
      }
      if (count == 2) {
        return showNumber
            ? arabicDual
            : arabicDual.replaceAll(RegExp(r'^\d+\s*'), '');
      }
      if (count >= 3 && count <= 10) {
        return showNumber ? "$count $arabicPlural".numTr() : arabicPlural;
      }
      return showNumber ? "$count $arabicSingular".numTr() : arabicSingular;
    }
    // English
    else {
      final plural = englishPlural ?? "${englishWord}s";

      if (count == 0) return "No $plural Found";
      if (count == 1) return showNumber ? "1 $englishWord" : englishWord;
      return showNumber ? "$count $plural" : plural;
    }
  }
}
