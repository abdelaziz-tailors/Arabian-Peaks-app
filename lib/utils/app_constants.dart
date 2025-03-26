import '../localization/models/language_model.dart';

class AppConstants {
  static const String appName = "Arabian Peaks";
  static const String baseUrl = "https://api.example.com";
  static const String userLoginToken = "user_token";
  static const String theme = 'theme';
  static const String countryCode = "country_code";
  static const String langKey = "lang";
  static const String languageCode = 'language_code';
  static List<LanguageModel> languages = [
    LanguageModel( languageName: 'English', countryCode: 'US', languageCode: 'en'),
    LanguageModel(languageName: 'Arabic', countryCode: 'SA', languageCode: 'ar'),
  ];

}