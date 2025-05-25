import "dart:developer";
import "package:arabian_peaks_app/app_loader.dart";
import "package:arabian_peaks_app/features/auth/controller/auth_controller.dart";
import "package:arabian_peaks_app/features/boat_details/controller/boat_details_controller.dart";
import "package:arabian_peaks_app/features/boats/controller/boats_controller.dart";
import "package:arabian_peaks_app/features/booking/controller/booking_controller.dart";
import "package:arabian_peaks_app/features/company/controller/company_controller.dart";
import "package:arabian_peaks_app/features/department/controller/department_controller.dart";
import "package:arabian_peaks_app/features/employees/controller/employees_controller.dart";
import "package:arabian_peaks_app/features/home/controller/home_controller.dart";
import "package:arabian_peaks_app/features/notification/controller/notification_controller.dart";
import "package:arabian_peaks_app/features/passenger/controller/passenger_controller.dart";
import "package:arabian_peaks_app/features/profile/controller/profile_controller.dart";
import "package:arabian_peaks_app/features/reserve/controller/reserve_controller.dart";
import "package:arabian_peaks_app/helpers/connectivity_service.dart";
import "package:arabian_peaks_app/shared/widgets/time_picker/date_time_provider.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "dart:io";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import 'package:hive_flutter/hive_flutter.dart';
import "package:permission_handler/permission_handler.dart";
import "package:provider/provider.dart";
import "package:shared_preferences/shared_preferences.dart";
import "di_container.dart" as di;
import "features/company/domain/models/region_model.dart";
import "features/search/controller/search_controller.dart";
import "features/wishlist/controller/wishlist_controller.dart";
import "localization/app_localization.dart";
import "localization/controllers/localization_controller.dart";
import "notification/my_notification.dart";
import "themes/controllers/theme_controller.dart";
import "themes/light_theme.dart";
import "utils/app_constants.dart";

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
SharedPreferences? prefs;

Future<void> requestNotificationPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print("User granted permission");
  } else {
    print("User denied or has not accepted permission");
  }
}

Future<void> initializeFirebase() async {
  if (Firebase.apps.isEmpty) {
    try {
      if (Platform.isAndroid) {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyDIOBL9M6pUDQTwmhWpMCbS-NeOm7asHWU",
              projectId: "1:926973945157:android:502494ebcb5b84b4388a2c",
              messagingSenderId: "926973945157",
              appId: "arabian-peaks-3f2a6"
          ),
        );
      }
      else if (Platform.isIOS) {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyDIOBL9M6pUDQTwmhWpMCbS-NeOm7asHWU",
              projectId: "1:926973945157:android:502494ebcb5b84b4388a2c",
              messagingSenderId: "926973945157",
              appId: "arabian-peaks-3f2a6"
          ),
        );
      }
      else {
        await Firebase.initializeApp();
        log('Using default Firebase initialization for non-mobile platform');
      }
    }
    catch (e) {
      rethrow;
    }
  }
  else {
    log('Firebase already initialized');
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  prefs = await SharedPreferences.getInstance();
  await Hive.initFlutter();
  Hive.registerAdapter(RegionModelAdapter());
  await Hive.openBox<RegionModel>('regionsBox');
  await di.init();
  ConnectivityService().initialize();
  // await requestNotificationPermission();
  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }
  await MyNotification.initialize(flutterLocalNotificationsPlugin);
  FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => di.sl<ThemeController>()),
      ChangeNotifierProvider(create: (context) => di.sl<LocalizationController>()),
      ChangeNotifierProvider(create: (context) => di.sl<AuthController>()),
      ChangeNotifierProvider(create: (context) => di.sl<ProfileController>()),
      ChangeNotifierProvider(create: (context) => di.sl<HomeController>()),
      ChangeNotifierProvider(create: (context) => di.sl<BoatsController>()),
      ChangeNotifierProvider(create: (context) => di.sl<SearchResultsController>()),
      ChangeNotifierProvider(create: (context) => di.sl<CompanyController>()),
      ChangeNotifierProvider(create: (context) => di.sl<WishlistController>()),
      ChangeNotifierProvider(create: (context) => di.sl<BoatDetailsController>()),
      ChangeNotifierProvider(create: (context) => di.sl<ReserveController>()),
      ChangeNotifierProvider(create: (context) => di.sl<PassengerController>()),
      ChangeNotifierProvider(create: (context) => di.sl<BookingController>()),
      ChangeNotifierProvider(create: (context) => di.sl<DepartmentController>()),
      ChangeNotifierProvider(create: (context) => di.sl<EmployeesController>()),
      ChangeNotifierProvider(create: (context) => di.sl<NotificationController>()),
      ChangeNotifierProvider(create: (context) => di.sl<DateTimeProvider>()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    checkInternetConnection(context);
    final langCode = Provider.of<LocalizationController>(context, listen: false).locale.languageCode;

    List<Locale> locals = [];
    for (var language in AppConstants.languages) {
      locals.add(Locale(language.languageCode!, language.countryCode));
    }
    return Consumer<ThemeController>(
      builder: (context, themeController, _) {
        return MaterialApp(
          title: AppConstants.appName,
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: light(langCode),
          locale: Provider.of<LocalizationController>(context).locale,
          localizationsDelegates: [
            AppLocalization.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            FallbackLocalizationDelegate(),
          ],
          builder: (context, child) {
            return MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling), child: child!);
          },
          supportedLocales: locals,
          home: AppLoader(),
        );
      },
    );
  }
}

class Get {
  static BuildContext? get context => navigatorKey.currentContext;
  static NavigatorState? get navigator => navigatorKey.currentState;
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

class FallbackLocalizationDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<MaterialLocalizations> load(Locale locale) async => const DefaultMaterialLocalizations();
  @override
  bool shouldReload(old) => false;
}

