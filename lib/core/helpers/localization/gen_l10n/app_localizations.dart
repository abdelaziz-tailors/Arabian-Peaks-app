import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @no_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get no_internet_connection;

  /// No description provided for @receive_timeout.
  ///
  /// In en, this message translates to:
  /// **'⏳ Receive timeout.'**
  String get receive_timeout;

  /// No description provided for @send_timeout.
  ///
  /// In en, this message translates to:
  /// **'⏳ Send timeout.'**
  String get send_timeout;

  /// No description provided for @request_error_status_code.
  ///
  /// In en, this message translates to:
  /// **'Request error - Status code:'**
  String get request_error_status_code;

  /// No description provided for @unknown_response_error.
  ///
  /// In en, this message translates to:
  /// **'❌ Unknown response error.'**
  String get unknown_response_error;

  /// No description provided for @unknown_connection_error.
  ///
  /// In en, this message translates to:
  /// **'❌ An unknown error occurred during the connection.'**
  String get unknown_connection_error;

  /// No description provided for @unknown_error.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Unknown error:'**
  String get unknown_error;

  /// No description provided for @user_name_is_required.
  ///
  /// In en, this message translates to:
  /// **'User name is required'**
  String get user_name_is_required;

  /// No description provided for @enter_valid_email_address.
  ///
  /// In en, this message translates to:
  /// **'Enter valid email address'**
  String get enter_valid_email_address;

  /// No description provided for @minimum_password_is_8_character.
  ///
  /// In en, this message translates to:
  /// **'Minimum password is 8 character'**
  String get minimum_password_is_8_character;

  /// No description provided for @hi_welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Hi! Welcome back,'**
  String get hi_welcome_back;

  /// No description provided for @we_ve_been_missed.
  ///
  /// In en, this message translates to:
  /// **'We’ve been missed'**
  String get we_ve_been_missed;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @full_name.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get full_name;

  /// No description provided for @enter_full_name.
  ///
  /// In en, this message translates to:
  /// **'Enter Full Name'**
  String get enter_full_name;

  /// No description provided for @full_name_is_required.
  ///
  /// In en, this message translates to:
  /// **'Full Name is required'**
  String get full_name_is_required;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enter_email.
  ///
  /// In en, this message translates to:
  /// **'Enter Email'**
  String get enter_email;

  /// No description provided for @email_is_required.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get email_is_required;

  /// No description provided for @phone_number.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_number;

  /// No description provided for @enter_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Enter Phone Number'**
  String get enter_phone_number;

  /// No description provided for @phone_number_is_required.
  ///
  /// In en, this message translates to:
  /// **'Phone Number is required'**
  String get phone_number_is_required;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enter_password.
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get enter_password;

  /// No description provided for @confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirm_password;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get change_password;

  /// No description provided for @company_name.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get company_name;

  /// No description provided for @enter_company_name.
  ///
  /// In en, this message translates to:
  /// **'Enter Company Name'**
  String get enter_company_name;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @enter_description.
  ///
  /// In en, this message translates to:
  /// **'Enter Description'**
  String get enter_description;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get booking;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @about_us.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get about_us;

  /// No description provided for @contact_us.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contact_us;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get error;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_language;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @no_company_found.
  ///
  /// In en, this message translates to:
  /// **'No Company Found'**
  String get no_company_found;

  /// No description provided for @please_add_company_first.
  ///
  /// In en, this message translates to:
  /// **'Please add company first'**
  String get please_add_company_first;

  /// No description provided for @add_company.
  ///
  /// In en, this message translates to:
  /// **'Add Company'**
  String get add_company;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @edit_personal_info.
  ///
  /// In en, this message translates to:
  /// **'Edit Personal Info'**
  String get edit_personal_info;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @terms_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get terms_conditions;

  /// No description provided for @edit_company_info.
  ///
  /// In en, this message translates to:
  /// **'Edit Company Info'**
  String get edit_company_info;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @departments.
  ///
  /// In en, this message translates to:
  /// **'Departments'**
  String get departments;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @company_reservations.
  ///
  /// In en, this message translates to:
  /// **'Company Reservations'**
  String get company_reservations;

  /// No description provided for @logout_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logout_confirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;

  /// No description provided for @yes_logout.
  ///
  /// In en, this message translates to:
  /// **'Yes, Logout'**
  String get yes_logout;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @mange_password.
  ///
  /// In en, this message translates to:
  /// **'Manage Password'**
  String get mange_password;

  /// No description provided for @app_language.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get app_language;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @arabic_ksa.
  ///
  /// In en, this message translates to:
  /// **'Arabic (KSA)'**
  String get arabic_ksa;

  /// No description provided for @english_us.
  ///
  /// In en, this message translates to:
  /// **'English (USA)'**
  String get english_us;

  /// No description provided for @english_uk.
  ///
  /// In en, this message translates to:
  /// **'English (UK)'**
  String get english_uk;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @enter_message.
  ///
  /// In en, this message translates to:
  /// **'Enter Message'**
  String get enter_message;

  /// No description provided for @message_is_required.
  ///
  /// In en, this message translates to:
  /// **'Message is required'**
  String get message_is_required;

  /// No description provided for @send_message.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get send_message;

  /// No description provided for @no_data_found.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get no_data_found;

  /// No description provided for @phone_number_must_contain_only_numbers.
  ///
  /// In en, this message translates to:
  /// **'Phone number must contain only numbers'**
  String get phone_number_must_contain_only_numbers;

  /// No description provided for @phone_number_must_be_exactly.
  ///
  /// In en, this message translates to:
  /// **'Phone number must be exactly'**
  String get phone_number_must_be_exactly;

  /// No description provided for @digits.
  ///
  /// In en, this message translates to:
  /// **'digits'**
  String get digits;

  /// No description provided for @this_field_is_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get this_field_is_required;

  /// No description provided for @attach_image.
  ///
  /// In en, this message translates to:
  /// **'Attach Image'**
  String get attach_image;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @recommended_boats.
  ///
  /// In en, this message translates to:
  /// **'Recommended Boats'**
  String get recommended_boats;

  /// No description provided for @best_boats.
  ///
  /// In en, this message translates to:
  /// **'Best Boats'**
  String get best_boats;

  /// No description provided for @discover_our_best_offers_and.
  ///
  /// In en, this message translates to:
  /// **'Discover our best offers and'**
  String get discover_our_best_offers_and;

  /// No description provided for @get_unforgettable.
  ///
  /// In en, this message translates to:
  /// **'Get unforgettable'**
  String get get_unforgettable;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'experience!'**
  String get experience;

  /// No description provided for @reserve_now.
  ///
  /// In en, this message translates to:
  /// **'Reserve Now'**
  String get reserve_now;

  /// No description provided for @reserve.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get reserve;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @specifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specifications;

  /// No description provided for @connection_time_out.
  ///
  /// In en, this message translates to:
  /// **'The connection to the server has timed out.'**
  String get connection_time_out;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @guests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guests;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @passenger.
  ///
  /// In en, this message translates to:
  /// **'Passenger'**
  String get passenger;

  /// No description provided for @passengers.
  ///
  /// In en, this message translates to:
  /// **'Passengers'**
  String get passengers;

  /// No description provided for @edit_reservation.
  ///
  /// In en, this message translates to:
  /// **'Edit Reservation'**
  String get edit_reservation;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @shape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get shape;

  /// No description provided for @forget_password.
  ///
  /// In en, this message translates to:
  /// **'Forget Password?'**
  String get forget_password;

  /// No description provided for @forget_password_title.
  ///
  /// In en, this message translates to:
  /// **'Forget Password'**
  String get forget_password_title;

  /// No description provided for @forget_password_instruction.
  ///
  /// In en, this message translates to:
  /// **'Please, enter your email address below to receive your user and a new password'**
  String get forget_password_instruction;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @get_stated.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_stated;

  /// No description provided for @luxury_sea_adventure.
  ///
  /// In en, this message translates to:
  /// **'Plan your luxury sea adventure with Arabian \nPeaks'**
  String get luxury_sea_adventure;

  /// No description provided for @any_boat_any_trip.
  ///
  /// In en, this message translates to:
  /// **'Any boat for any trip'**
  String get any_boat_any_trip;

  /// No description provided for @do_not_have_an_account.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get do_not_have_an_account;

  /// No description provided for @onboarding_1_title.
  ///
  /// In en, this message translates to:
  /// **'🌊 Welcome Aboard!'**
  String get onboarding_1_title;

  /// No description provided for @onboarding_1_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Journey Begins Here Discover unforgettable boat trips, explore hidden gems, and set sail with ease.\nBook. Cruise. Relax.'**
  String get onboarding_1_subtitle;

  /// No description provided for @onboarding_1_caption.
  ///
  /// In en, this message translates to:
  /// **'Arabian Peaks for boating'**
  String get onboarding_1_caption;

  /// No description provided for @onboarding_2_title.
  ///
  /// In en, this message translates to:
  /// **'🌟 Luxury Experience Style'**
  String get onboarding_2_title;

  /// No description provided for @onboarding_2_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Arabian Peaks\nSail in Style, Arrive in Elegance Indulge in bespoke boat journeys designed for comfort, class, and unforgettable memories.\nYour premium escape starts here.'**
  String get onboarding_2_subtitle;

  /// No description provided for @onboarding_2_caption.
  ///
  /// In en, this message translates to:
  /// **'Adventure Awaits'**
  String get onboarding_2_caption;

  /// No description provided for @onboarding_3_title.
  ///
  /// In en, this message translates to:
  /// **'🏝 Relaxation & Escape Style'**
  String get onboarding_3_title;

  /// No description provided for @onboarding_3_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Escape the Everyday\nSail. Breathe. Unwind.\nLeave your worries ashore and cruise into serenity with Arabian Peaks.\nYour peaceful getaway is just a booking away.'**
  String get onboarding_3_subtitle;

  /// No description provided for @onboarding_3_caption.
  ///
  /// In en, this message translates to:
  /// **'Join the Community'**
  String get onboarding_3_caption;

  /// No description provided for @already_have_an_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get already_have_an_account;

  /// No description provided for @agree_with.
  ///
  /// In en, this message translates to:
  /// **'Agree with'**
  String get agree_with;

  /// No description provided for @agree_terms.
  ///
  /// In en, this message translates to:
  /// **'Please Agree with Terms & Conditions'**
  String get agree_terms;

  /// No description provided for @name_min_length.
  ///
  /// In en, this message translates to:
  /// **'The name must be at least 2 characters'**
  String get name_min_length;

  /// No description provided for @verification_code.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verification_code;

  /// No description provided for @enter_verification_code.
  ///
  /// In en, this message translates to:
  /// **'Please, enter the 4 digit activation code we just sent to email'**
  String get enter_verification_code;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi!'**
  String get hi;

  /// No description provided for @hi_welcome.
  ///
  /// In en, this message translates to:
  /// **'Hi! Welcome'**
  String get hi_welcome;

  /// No description provided for @enter_activation_code.
  ///
  /// In en, this message translates to:
  /// **'Please, enter the 4-digit activation code we just sent to your email'**
  String get enter_activation_code;

  /// No description provided for @enter_4_digits.
  ///
  /// In en, this message translates to:
  /// **'You must enter 4 digits'**
  String get enter_4_digits;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @otp_not_received.
  ///
  /// In en, this message translates to:
  /// **'Don’t receive OTP?'**
  String get otp_not_received;

  /// No description provided for @resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resend_code;

  /// No description provided for @reset_password.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get reset_password;

  /// No description provided for @reset_password_instruction.
  ///
  /// In en, this message translates to:
  /// **'Please, enter your email address below to receive your user details and a new password'**
  String get reset_password_instruction;

  /// No description provided for @email_address.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email_address;

  /// No description provided for @continue_word.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_word;

  /// No description provided for @update_password.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get update_password;

  /// No description provided for @new_password_instruction.
  ///
  /// In en, this message translates to:
  /// **'Your new password must be different from previously used password'**
  String get new_password_instruction;

  /// No description provided for @new_password.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get new_password;

  /// No description provided for @enter_new_password.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get enter_new_password;

  /// No description provided for @password_min_length.
  ///
  /// In en, this message translates to:
  /// **'The password must be at least 8 characters'**
  String get password_min_length;

  /// No description provided for @confirm_new_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirm_new_password;

  /// No description provided for @enter_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm your new password'**
  String get enter_confirm_password;

  /// No description provided for @password_mismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get password_mismatch;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @reserve_form.
  ///
  /// In en, this message translates to:
  /// **'Reserve Form'**
  String get reserve_form;

  /// No description provided for @fill_info.
  ///
  /// In en, this message translates to:
  /// **'Please, Fill your information below.'**
  String get fill_info;

  /// No description provided for @boat_name.
  ///
  /// In en, this message translates to:
  /// **'Boat Name'**
  String get boat_name;

  /// No description provided for @check_in.
  ///
  /// In en, this message translates to:
  /// **'Check In'**
  String get check_in;

  /// No description provided for @check_out.
  ///
  /// In en, this message translates to:
  /// **'Check Out'**
  String get check_out;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @enter_passengers.
  ///
  /// In en, this message translates to:
  /// **'Enter number of passengers'**
  String get enter_passengers;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @port.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get port;

  /// No description provided for @select_date.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get select_date;

  /// No description provided for @required_fields_fill.
  ///
  /// In en, this message translates to:
  /// **'Please fill all the required fields.'**
  String get required_fields_fill;

  /// No description provided for @choose_time.
  ///
  /// In en, this message translates to:
  /// **'Choose Time'**
  String get choose_time;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @field_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get field_required;

  /// No description provided for @valid_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get valid_number;

  /// No description provided for @passengers_details.
  ///
  /// In en, this message translates to:
  /// **'Passengers Details'**
  String get passengers_details;

  /// No description provided for @add_new_passenger.
  ///
  /// In en, this message translates to:
  /// **'Add New Passenger'**
  String get add_new_passenger;

  /// No description provided for @thank_you.
  ///
  /// In en, this message translates to:
  /// **'Thank You!!'**
  String get thank_you;

  /// No description provided for @go_to_home.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get go_to_home;

  /// No description provided for @thanks_for_reserving_message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for booking your boat trip with Arabian Peaks! We\'re thrilled to have you on board and can’t wait to welcome you aboard for an unforgettable experience on the water. Get ready to relax, explore, and enjoy every moment'**
  String get thanks_for_reserving_message;

  /// No description provided for @lorem_text.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur. Quis euismod vivamus purus nec pellentesque.'**
  String get lorem_text;

  /// No description provided for @passenger_name.
  ///
  /// In en, this message translates to:
  /// **'Passenger Name'**
  String get passenger_name;

  /// No description provided for @expire_date.
  ///
  /// In en, this message translates to:
  /// **'Expire Date'**
  String get expire_date;

  /// No description provided for @enter_passenger_name.
  ///
  /// In en, this message translates to:
  /// **'Enter the passenger\'s name'**
  String get enter_passenger_name;

  /// No description provided for @enter_passenger_email.
  ///
  /// In en, this message translates to:
  /// **'Enter the passenger\'s email address'**
  String get enter_passenger_email;

  /// No description provided for @please_enter.
  ///
  /// In en, this message translates to:
  /// **'Please enter'**
  String get please_enter;

  /// No description provided for @add_passenger.
  ///
  /// In en, this message translates to:
  /// **'Add Passenger'**
  String get add_passenger;

  /// No description provided for @please_select.
  ///
  /// In en, this message translates to:
  /// **'Please select the'**
  String get please_select;

  /// No description provided for @id_card.
  ///
  /// In en, this message translates to:
  /// **'ID Card'**
  String get id_card;

  /// No description provided for @no_passenger_found.
  ///
  /// In en, this message translates to:
  /// **'No Passenger Found'**
  String get no_passenger_found;

  /// No description provided for @remove_passenger.
  ///
  /// In en, this message translates to:
  /// **'Remove Passenger'**
  String get remove_passenger;

  /// No description provided for @remove_passenger_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove this passenger from the passengers list?'**
  String get remove_passenger_confirmation;

  /// No description provided for @yes_remove.
  ///
  /// In en, this message translates to:
  /// **'Yes, Remove'**
  String get yes_remove;

  /// No description provided for @no_notices.
  ///
  /// In en, this message translates to:
  /// **'No Notices'**
  String get no_notices;

  /// No description provided for @you_do_not_have_notices_yet.
  ///
  /// In en, this message translates to:
  /// **'You do not have notices yet, please\n come back later.'**
  String get you_do_not_have_notices_yet;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @search_filter.
  ///
  /// In en, this message translates to:
  /// **'Search Filter'**
  String get search_filter;

  /// No description provided for @no_item_found.
  ///
  /// In en, this message translates to:
  /// **'No item found'**
  String get no_item_found;

  /// No description provided for @no_Booking_found.
  ///
  /// In en, this message translates to:
  /// **'No booking found'**
  String get no_Booking_found;

  /// No description provided for @no_data_in_wishlist.
  ///
  /// In en, this message translates to:
  /// **'No data in wishlist'**
  String get no_data_in_wishlist;

  /// No description provided for @please_add_boat_to_wishlist.
  ///
  /// In en, this message translates to:
  /// **'Please add boat to wishlist'**
  String get please_add_boat_to_wishlist;

  /// No description provided for @no_connection.
  ///
  /// In en, this message translates to:
  /// **'No Connection'**
  String get no_connection;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @select_location.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get select_location;

  /// No description provided for @rate_boat.
  ///
  /// In en, this message translates to:
  /// **'Rate Boat'**
  String get rate_boat;

  /// No description provided for @show_less.
  ///
  /// In en, this message translates to:
  /// **'Show Less'**
  String get show_less;

  /// No description provided for @show_more.
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get show_more;

  /// No description provided for @search_for_a_country.
  ///
  /// In en, this message translates to:
  /// **'Search for a country'**
  String get search_for_a_country;

  /// No description provided for @select_your_country.
  ///
  /// In en, this message translates to:
  /// **'Select your country'**
  String get select_your_country;

  /// No description provided for @company_registration.
  ///
  /// In en, this message translates to:
  /// **'Company Registration'**
  String get company_registration;

  /// No description provided for @add_your_company.
  ///
  /// In en, this message translates to:
  /// **'Add your company'**
  String get add_your_company;

  /// No description provided for @remove_boat.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove this boat from wishlist?'**
  String get remove_boat;

  /// No description provided for @remove_boat_button.
  ///
  /// In en, this message translates to:
  /// **'Remove Boat'**
  String get remove_boat_button;

  /// No description provided for @no_favorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites'**
  String get no_favorites;

  /// No description provided for @no_favorites_message.
  ///
  /// In en, this message translates to:
  /// **'You have nothing on your list yet. It\'s never too late to change it :)'**
  String get no_favorites_message;

  /// No description provided for @remove_employee.
  ///
  /// In en, this message translates to:
  /// **'Remove Employee'**
  String get remove_employee;

  /// No description provided for @remove_employee_message.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove this employee from the retained staff list?'**
  String get remove_employee_message;

  /// No description provided for @search_for_region.
  ///
  /// In en, this message translates to:
  /// **'Search for a region...'**
  String get search_for_region;

  /// No description provided for @re_booking.
  ///
  /// In en, this message translates to:
  /// **'Re-Booking'**
  String get re_booking;

  /// No description provided for @employees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get employees;

  /// No description provided for @enter_id_number.
  ///
  /// In en, this message translates to:
  /// **'Please enter your ID number'**
  String get enter_id_number;

  /// No description provided for @id_number_exact_digits.
  ///
  /// In en, this message translates to:
  /// **'ID number must be exactly {digits} digits'**
  String id_number_exact_digits(Object digits);

  /// No description provided for @id_number_only_numbers.
  ///
  /// In en, this message translates to:
  /// **'ID number must contain only numbers'**
  String get id_number_only_numbers;

  /// No description provided for @id_number.
  ///
  /// In en, this message translates to:
  /// **'ID Number'**
  String get id_number;

  /// No description provided for @enter_passenger_id_number.
  ///
  /// In en, this message translates to:
  /// **'Enter the passenger\'s ID number'**
  String get enter_passenger_id_number;

  /// No description provided for @document_photo_front_side.
  ///
  /// In en, this message translates to:
  /// **'Document\'s photo from the front side'**
  String get document_photo_front_side;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @reupload.
  ///
  /// In en, this message translates to:
  /// **'Reupload'**
  String get reupload;

  /// No description provided for @document_photo_back_side.
  ///
  /// In en, this message translates to:
  /// **'Document\'s photo from the back side'**
  String get document_photo_back_side;

  /// No description provided for @please_upload_both_images.
  ///
  /// In en, this message translates to:
  /// **'Please upload both images'**
  String get please_upload_both_images;

  /// No description provided for @add_passenger_first.
  ///
  /// In en, this message translates to:
  /// **'You should add passenger first'**
  String get add_passenger_first;

  /// No description provided for @results_for.
  ///
  /// In en, this message translates to:
  /// **'Results for'**
  String get results_for;

  /// No description provided for @clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clear_all;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @ex.
  ///
  /// In en, this message translates to:
  /// **'Ex:'**
  String get ex;

  /// No description provided for @no_departments.
  ///
  /// In en, this message translates to:
  /// **'No Departments'**
  String get no_departments;

  /// No description provided for @add_new_department.
  ///
  /// In en, this message translates to:
  /// **'Add New Department'**
  String get add_new_department;

  /// No description provided for @add_department.
  ///
  /// In en, this message translates to:
  /// **'Add Department'**
  String get add_department;

  /// No description provided for @department_name.
  ///
  /// In en, this message translates to:
  /// **'Department Name'**
  String get department_name;

  /// No description provided for @ex_customer_service.
  ///
  /// In en, this message translates to:
  /// **'Ex: Customer Service'**
  String get ex_customer_service;

  /// No description provided for @department_description.
  ///
  /// In en, this message translates to:
  /// **'Department Description'**
  String get department_description;

  /// No description provided for @write_description.
  ///
  /// In en, this message translates to:
  /// **'Write a brief description of the department’s role and responsibilities within the company'**
  String get write_description;

  /// No description provided for @remove_department.
  ///
  /// In en, this message translates to:
  /// **'Remove Department'**
  String get remove_department;

  /// No description provided for @remove_department_confirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to remove this Department from the Department list?'**
  String get remove_department_confirm;

  /// No description provided for @department_details.
  ///
  /// In en, this message translates to:
  /// **'Department Details'**
  String get department_details;

  /// No description provided for @empty_list_message.
  ///
  /// In en, this message translates to:
  /// **'You have nothing on your list yet.\nIt’s never too late to change it'**
  String get empty_list_message;

  /// No description provided for @update_department.
  ///
  /// In en, this message translates to:
  /// **'Update Department'**
  String get update_department;

  /// No description provided for @add_new_employee.
  ///
  /// In en, this message translates to:
  /// **'Add New Employee'**
  String get add_new_employee;

  /// No description provided for @responsibility.
  ///
  /// In en, this message translates to:
  /// **'Responsibility'**
  String get responsibility;

  /// No description provided for @head.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get head;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @update_employee.
  ///
  /// In en, this message translates to:
  /// **'Update Employee'**
  String get update_employee;

  /// No description provided for @no_employees.
  ///
  /// In en, this message translates to:
  /// **'No Employees'**
  String get no_employees;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @congratulations_successfully.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You have successfully confirmed your new password. Please use your new password when logging in'**
  String get congratulations_successfully;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @trip_feedback.
  ///
  /// In en, this message translates to:
  /// **'How was the trip?'**
  String get trip_feedback;

  /// No description provided for @write_comment.
  ///
  /// In en, this message translates to:
  /// **'Write your comment here...'**
  String get write_comment;

  /// No description provided for @add_departments.
  ///
  /// In en, this message translates to:
  /// **'Add Departments'**
  String get add_departments;

  /// No description provided for @skip_now.
  ///
  /// In en, this message translates to:
  /// **'Skip Now'**
  String get skip_now;

  /// No description provided for @go_home.
  ///
  /// In en, this message translates to:
  /// **'Go Home'**
  String get go_home;

  /// No description provided for @exit_app_prompt.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the app?'**
  String get exit_app_prompt;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @password_manger.
  ///
  /// In en, this message translates to:
  /// **'Password Manager'**
  String get password_manger;

  /// No description provided for @old_password.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get old_password;

  /// No description provided for @enter_old_password.
  ///
  /// In en, this message translates to:
  /// **'Enter your old password'**
  String get enter_old_password;

  /// No description provided for @at_least_8_chars.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get at_least_8_chars;

  /// No description provided for @contains_uppercase.
  ///
  /// In en, this message translates to:
  /// **'Contains Uppercase'**
  String get contains_uppercase;

  /// No description provided for @contains_lowercase.
  ///
  /// In en, this message translates to:
  /// **'Contains Lowercase'**
  String get contains_lowercase;

  /// No description provided for @contains_numbers.
  ///
  /// In en, this message translates to:
  /// **'Contains Numbers'**
  String get contains_numbers;

  /// No description provided for @contains_punctuation.
  ///
  /// In en, this message translates to:
  /// **'Contains Punctuation'**
  String get contains_punctuation;

  /// No description provided for @no_sensitive_info.
  ///
  /// In en, this message translates to:
  /// **'No Sensitive Information'**
  String get no_sensitive_info;

  /// No description provided for @password_is_required.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get password_is_required;

  /// No description provided for @change_password_description.
  ///
  /// In en, this message translates to:
  /// **'The new password must contain at least 8 characters.'**
  String get change_password_description;

  /// No description provided for @password_too_short.
  ///
  /// In en, this message translates to:
  /// **'Password too shortً'**
  String get password_too_short;

  /// No description provided for @password_must_not_match_old_password.
  ///
  /// In en, this message translates to:
  /// **'Password must not match the old password'**
  String get password_must_not_match_old_password;

  /// No description provided for @password_contains_sensitive_info.
  ///
  /// In en, this message translates to:
  /// **'Password must not match the old password'**
  String get password_contains_sensitive_info;

  /// No description provided for @logout_all_devices.
  ///
  /// In en, this message translates to:
  /// **'You must sign out of other devices. You can select this option if someone else is using your account.'**
  String get logout_all_devices;

  /// No description provided for @please_make_sure_your_internet_service_is_available_and_try_again.
  ///
  /// In en, this message translates to:
  /// **'Please make sure your internet service is available and try again'**
  String get please_make_sure_your_internet_service_is_available_and_try_again;

  /// No description provided for @try_again.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get try_again;

  /// No description provided for @mark_as_read.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get mark_as_read;

  /// No description provided for @boat_capacity_is.
  ///
  /// In en, this message translates to:
  /// **'Boat capacity is'**
  String get boat_capacity_is;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @please_update.
  ///
  /// In en, this message translates to:
  /// **'Please Update'**
  String get please_update;

  /// No description provided for @update_now.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get update_now;

  /// No description provided for @password_is_not_strong.
  ///
  /// In en, this message translates to:
  /// **' number, and one special character, and be at least 8 characters long.'**
  String get password_is_not_strong;

  /// No description provided for @check_out_before_check_in.
  ///
  /// In en, this message translates to:
  /// **'Check out before check in'**
  String get check_out_before_check_in;

  /// No description provided for @oops.
  ///
  /// In en, this message translates to:
  /// **'OOPS'**
  String get oops;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'RETRY'**
  String get retry;

  /// No description provided for @confirm_password_must_be_required.
  ///
  /// In en, this message translates to:
  /// **'Confirm password is required'**
  String get confirm_password_must_be_required;

  /// No description provided for @confirm_password_not_matched.
  ///
  /// In en, this message translates to:
  /// **'Passwords Mismatch'**
  String get confirm_password_not_matched;

  /// No description provided for @or_with_zero.
  ///
  /// In en, this message translates to:
  /// **'or with zero'**
  String get or_with_zero;

  /// No description provided for @no_passengers.
  ///
  /// In en, this message translates to:
  /// **'No Passengers'**
  String get no_passengers;

  /// No description provided for @reservation_creator.
  ///
  /// In en, this message translates to:
  /// **'Reservation Creator'**
  String get reservation_creator;

  /// No description provided for @why_do_u_want_to_cancel_reservation.
  ///
  /// In en, this message translates to:
  /// **'Why do you want to cancel reservation?'**
  String get why_do_u_want_to_cancel_reservation;

  /// No description provided for @cancellation_reason.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason'**
  String get cancellation_reason;

  /// No description provided for @cancel_reservation.
  ///
  /// In en, this message translates to:
  /// **'Cancel Reservation'**
  String get cancel_reservation;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @cancellation_reason_is_required.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason is required'**
  String get cancellation_reason_is_required;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get department;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
