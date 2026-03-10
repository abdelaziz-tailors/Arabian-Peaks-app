import "dart:io";

import "package:arabian_peaks_app/app_loader.dart";
import "package:arabian_peaks_app/features/auth/controller/auth_controller.dart";
import "package:arabian_peaks_app/features/boat_details/controller/boat_details_controller.dart";
import "package:arabian_peaks_app/features/boats/controller/boats_controller.dart";
import "package:arabian_peaks_app/features/booking/controller/booking_controller.dart";
import "package:arabian_peaks_app/features/company/controller/company_controller.dart";
import "package:arabian_peaks_app/features/department/controller/department_controller.dart";
import "package:arabian_peaks_app/features/employees/controller/employees_controller.dart";
import "package:arabian_peaks_app/features/force_update/presentation/screens/force_update_screen.dart";
import "package:arabian_peaks_app/features/home/controller/home_controller.dart";
import "package:arabian_peaks_app/features/notification/controller/notification_controller.dart";
import "package:arabian_peaks_app/features/passenger/controller/passenger_controller.dart";
import "package:arabian_peaks_app/features/profile/controller/profile_controller.dart";
import "package:arabian_peaks_app/features/reserve/controller/reserve_controller.dart";
import "package:arabian_peaks_app/helpers/connectivity_service.dart";
import "package:arabian_peaks_app/shared/widgets/time_picker/date_time_provider.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:firebase_remote_config/firebase_remote_config.dart";
import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import 'package:hive_flutter/hive_flutter.dart';
import "package:overlay_support/overlay_support.dart";
import "package:package_info_plus/package_info_plus.dart";
import "package:permission_handler/permission_handler.dart";
import "package:provider/provider.dart";
import "package:shared_preferences/shared_preferences.dart";

import "di_container.dart" as di;
import "features/company/domain/models/region_model.dart";
import "features/search/controller/search_controller.dart";
import "features/wishlist/controller/wishlist_controller.dart";
import "firebase_options.dart";
import "localization/app_localization.dart";
import "localization/controllers/localization_controller.dart";
import "notification/my_notification.dart";
import "themes/controllers/theme_controller.dart";
import "themes/light_theme.dart";
import "utils/app_constants.dart";

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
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
    debugPrint("User granted permission");
  } else {
    debugPrint("User denied or has not accepted permission");
  }
}

class ForceUpdateInfo {
  final bool shouldForceUpdate;
  final String storeUrl;

  ForceUpdateInfo({required this.shouldForceUpdate, required this.storeUrl});
}

bool _isVersionLower(String current, String required) {
  List<int> c = current.split('.').map(int.parse).toList();
  List<int> r = required.split('.').map(int.parse).toList();

  for (int i = 0; i < 3; i++) {
    if (c[i] < r[i]) return true;
    if (c[i] > r[i]) return false;
  }
  return false;
}

Future<ForceUpdateInfo> _initializeRemoteConfig() async {
  try {
    final remoteConfig = FirebaseRemoteConfig.instance;

    await remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: Duration.zero,
      ),
    );

    await remoteConfig.setDefaults({
      'force_update_version': '1.0.0',
      'store_url': 'https://www.google.com',
    });

    await remoteConfig.fetchAndActivate();

    final requiredVersion = remoteConfig.getString(
      Platform.isAndroid ? 'android_version' : 'ios_version',
    );
    final storeUrl = remoteConfig.getString(
      Platform.isIOS ? 'app_store_url' : 'google_play_url',
    );

    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;

    bool shouldForce = _isVersionLower(currentVersion, requiredVersion);

    return ForceUpdateInfo(shouldForceUpdate: shouldForce, storeUrl: storeUrl);
  } catch (e) {
    debugPrint('⚠️ RemoteConfig fetch failed: $e');
    // fallback
    return ForceUpdateInfo(
      shouldForceUpdate: false,
      storeUrl: 'https://www.google.com',
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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
  final forceUpdateInfo = await _initializeRemoteConfig();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => di.sl<ThemeController>()),
        ChangeNotifierProvider(
          create: (context) => di.sl<LocalizationController>(),
        ),
        ChangeNotifierProvider(create: (context) => di.sl<AuthController>()),
        ChangeNotifierProvider(create: (context) => di.sl<ProfileController>()),
        ChangeNotifierProvider(create: (context) => di.sl<HomeController>()),
        ChangeNotifierProvider(create: (context) => di.sl<BoatsController>()),
        ChangeNotifierProvider(
          create: (context) => di.sl<SearchResultsController>(),
        ),
        ChangeNotifierProvider(create: (context) => di.sl<CompanyController>()),
        ChangeNotifierProvider(
          create: (context) => di.sl<WishlistController>(),
        ),
        ChangeNotifierProvider(
          create: (context) => di.sl<BoatDetailsController>(),
        ),
        ChangeNotifierProvider(create: (context) => di.sl<ReserveController>()),
        ChangeNotifierProvider(
          create: (context) => di.sl<PassengerController>(),
        ),
        ChangeNotifierProvider(create: (context) => di.sl<BookingController>()),
        ChangeNotifierProvider(
          create: (context) => di.sl<DepartmentController>(),
        ),
        ChangeNotifierProvider(
          create: (context) => di.sl<EmployeesController>(),
        ),
        ChangeNotifierProvider(
          create: (context) => di.sl<NotificationController>(),
        ),
        ChangeNotifierProvider(create: (context) => di.sl<DateTimeProvider>()),
      ],
      child: MyApp(
        forceUpdate: forceUpdateInfo.shouldForceUpdate,
        storeUrl: forceUpdateInfo.storeUrl,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.forceUpdate, required this.storeUrl});
  final bool forceUpdate;
  final String storeUrl;

  @override
  Widget build(BuildContext context) {
    checkInternetConnection(context);

    final langCode =
        Provider.of<LocalizationController>(
          context,
          listen: false,
        ).locale.languageCode;

    List<Locale> locals = [];
    for (var language in AppConstants.languages) {
      locals.add(Locale(language.languageCode!, language.countryCode));
    }

    return Consumer<ThemeController>(
      builder: (context, themeController, _) {
        return OverlaySupport(
          child: MaterialApp(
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
            supportedLocales: locals,

            builder: (context, child) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (forceUpdate) {
                  navigatorKey.currentState?.pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => ForceUpdateScreen(storeUrl: storeUrl),
                    ),
                  );
                }
              });

              return MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.noScaling),
                child: child!,
              );
            },

            home: AppLoader(),
          ),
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
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class FallbackLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      const DefaultMaterialLocalizations();
  @override
  bool shouldReload(old) => false;
}
