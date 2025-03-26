import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_it/get_it.dart';
import '../data/datasource/remote/dio/dio_client.dart';
import '../themes/controllers/theme_controller.dart';
import 'data/datasource/remote/dio/logging_interceptor.dart';
import 'helpers/network_info.dart';
import 'localization/controllers/localization_controller.dart';
import 'utils/app_constants.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ✅ Core
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => NetworkInfo(sl()));

  // ✅ Dio Client
  sl.registerLazySingleton(
    () => DioClient(
      AppConstants.baseUrl,
      sl(),
      loggingInterceptor: sl(),
      sharedPreferences: sl(),
    ),
  );

  // ✅ Controllers
  sl.registerFactory(() => ThemeController(sharedPreferences: sl()));
  sl.registerFactory(() => LocalizationController(sharedPreferences: sl(), dioClient: sl()));

  print("✅ Dependency Injection Initialized Successfully!");
}
