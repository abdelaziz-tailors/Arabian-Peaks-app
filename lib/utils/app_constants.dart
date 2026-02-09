import '../localization/models/language_model.dart';

class AppConstants {
  static const String appName = "Arabian Peaks";
  static const String baseUrl = "https://arabianbeaks.arabian11.thetailors.tech/api/";
  static const String userLoginToken = "token";
  static const String theme = 'theme';
  static const String countryCode = "country_code";
  static const String lang = 'lang';
  static const String dioLang = 'Accept-Language';
  static const String languageCode = 'language_code';
  static List<LanguageModel> languages = [
    LanguageModel(languageName: 'Arabic', countryCode: 'SA', languageCode: 'ar'),
    LanguageModel( languageName: 'English', countryCode: 'US', languageCode: 'en'),
  ];
// ----------------------------- Auth ---------------------------------------  //
  static const String tokenUri = "v1/update-fcm-token";
  static const String kLoginURL = "v1/login";
  static const String kRegisterURL = "v1/register";
  static const String kLogoutURL = "v1/logout";
  static const String kUpdatePasswordURL = "v1/password-reset/change-password";
  static const String kForgetPasswordURL = "v1/password-reset/send-otp";
  static const String kVerifyOtpURL = "v1/password-reset/verify-otp";
  static const String kVerifyEmailURL = "v1/register/verify-email";
  static const String kDeleteAccountURL = "v1/me/profile";
  static const String kAboutUsURL = "v1/about-us";
  static const String kContactUsURL = "v1/contact-us";
  static const String kTerms = "v1/terms-conditions";
  static const String kChangePasswordURL = "v1/change-password";


  // ------------------- Notifications ----------------------- //
  static const String kNotificationURL = "v1/notifications";
  static const String kMarkAsRead = "v1/notifications/mark-all-read";

  // ------------------- Boat ----------------------- //
  static const String kRate = "reviews";
  static const String kBoatsURL = "v1/boats";
  static const String kBestBoats = "v1/best-boats";
  static const String kRecommendedBoats = "v1/recommended-boats";
  // ------------------- wishlist ----------------------- //
  static const String kWishListToggleURL = "v1/wishlist/toggle";
  static const String kWishListURL = "v1/wishlist";
  // ------------------- regions ----------------------- //

  static const String kRegionsURL = "v1/regions";
  // ------------------- reservations ----------------------- //

  static const String kReservations = "v1/reservations";

  static const String kCompanyReservations = "v1/company/reservations";

  // ------------------- passengers ----------------------- //

  static const String kCreatePassengers = "passengers";
  static const String kCreatePassengerPartTwoURL = "v1/passengers";
  static const String kMyProfileURL = "v1/me/profile";
  static const String kSettings = "v1/settings";

  // ------------------- Company ----------------------- //

  static const String kCompanyProfileURL = "v1/me/company";
  static const String kCountryURL = "v1/countries";

  // ------------------------- Employees --------------------------- //
  static const String kEmployeesURL = "v1/employees";
  static const String kEmployeesV1URL = "employees";

  // ------------------------- Departments --------------------------- //
  static const String kAllDepartment = "v1/me/departments";
  static const String kDepartmentURL = "v1/departments";

}