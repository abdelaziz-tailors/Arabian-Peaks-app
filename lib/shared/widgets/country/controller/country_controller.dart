import 'package:flutter/cupertino.dart';

class CountryController with ChangeNotifier {
  String selectedCode = "+02"; // الدولة الافتراضية (مصر)
  String selectedCountry = "Egypt (EGY)"; // اسم الدولة الافتراضي

  List<Map<String, String>> countries = [
    {"code": "+02", "name": "Egypt (EGY)", "flag": "🇪🇬"},
    {"code": "+966", "name": "Saudi Arabia (KSA)", "flag": "🇸🇦"},
    {"code": "+971", "name": "United Arab Emirates (UAE)", "flag": "🇦🇪"},
    {"code": "+974", "name": "Qatar (QA)", "flag": "🇶🇦"},
    {"code": "+965", "name": "Kuwait (KW)", "flag": "🇰🇼"},
    {"code": "+1", "name": "United States (USA)", "flag": "🇺🇸"},
    {"code": "+44", "name": "United Kingdom (UK)", "flag": "🇬🇧"},
    {"code": "+91", "name": "India (IN)", "flag": "🇮🇳"},
    {"code": "+33", "name": "France (FR)", "flag": "🇫🇷"},
    {"code": "+49", "name": "Germany (DE)", "flag": "🇩🇪"},
    {"code": "+61", "name": "Australia (AU)", "flag": "🇦🇺"},
  ];

  final Map<String, int> countryIDLengths = {
    "+02": 14, // مصر
    "+966": 10, // السعودية
    "+971": 15, // الإمارات
    "+974": 11, // قطر
    "+965": 12, // الكويت
    "+1": 9, // أمريكا
    "+44": 10, // بريطانيا
    "+91": 12, // الهند
    "+33": 10, // فرنسا
    "+49": 11, // ألمانيا
    "+61": 9, // أستراليا
  };

  final Map<String, int> countryPhoneLengths = {
    "+02": 11,  // مصر
    "+966": 9,  // السعودية
    "+971": 9,  // الإمارات
    "+974": 8,  // قطر
    "+965": 8,  // الكويت
    "+1": 10,   // أمريكا
    "+44": 10,  // بريطانيا
    "+91": 10,  // الهند
    "+33": 9,   // فرنسا
    "+49": 10,  // ألمانيا
    "+61": 9,   // أستراليا
  };


}