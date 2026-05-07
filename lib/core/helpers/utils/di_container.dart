import 'package:arabian_peaks_app/core/helpers/localization/locale_cubit.dart';
import 'package:arabian_peaks_app/core/helpers/utils/app_constants.dart';
import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/features/auth/domain/domain/auth_repo.dart';
import 'package:arabian_peaks_app/features/auth/domain/domain/auth_repo_interface.dart';
import 'package:arabian_peaks_app/features/auth/domain/services/auth_service.dart';
import 'package:arabian_peaks_app/features/auth/domain/services/auth_service_interface.dart';
import 'package:arabian_peaks_app/features/boats/domain/services/boats_service.dart';
import 'package:arabian_peaks_app/features/boats/domain/services/boats_service_interface.dart';
import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/booking/domain/services/booking_service_interface.dart';
import 'package:arabian_peaks_app/features/home/controller/home_controller.dart';
import 'package:arabian_peaks_app/features/home/domain/domain/home_repo.dart';
import 'package:arabian_peaks_app/features/home/domain/domain/home_repo_interface.dart';
import 'package:arabian_peaks_app/features/home/domain/services/home_service.dart';
import 'package:arabian_peaks_app/features/home/domain/services/home_service_interface.dart';
import 'package:arabian_peaks_app/features/reserve/domain/repo/reserve_repo.dart';
import 'package:arabian_peaks_app/core/helpers/utils/connectivity_controller.dart';
import 'package:arabian_peaks_app/core/shared/widgets/time_picker/date_time_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/themes/controllers/theme_controller.dart';
import '../../data/datasource/remote/dio/logging_interceptor.dart';
import '../../../features/boat_details/controller/boat_details_controller.dart';
import '../../../features/boat_details/domain/domain/boat_details_repo.dart';
import '../../../features/boat_details/domain/domain/boat_details_repo_interface.dart';
import '../../../features/boat_details/domain/services/boat_details_service.dart';
import '../../../features/boat_details/domain/services/boat_details_service_interface.dart';
import '../../../features/boats/controller/boats_controller.dart';
import '../../../features/boats/domain/domain/boats_repo_interface.dart';
import '../../../features/boats/domain/domain/boats_repo.dart';
import '../../../features/booking/domain/domain/booking_repo.dart';
import '../../../features/booking/domain/domain/booking_repo_interface.dart';
import '../../../features/booking/domain/services/booking_service.dart';
import '../../../features/company/controller/company_controller.dart';
import '../../../features/company/domain/domain/company_repo_interface.dart';
import '../../../features/company/domain/domain/company_repo.dart';
import '../../../features/company/domain/services/company_service.dart';
import '../../../features/company/domain/services/company_service_interface.dart';
import '../../../features/department/controller/department_controller.dart';
import '../../../features/department/domain/domain/department_repo_interface.dart';
import '../../../features/department/domain/domain/department_repo.dart';
import '../../../features/department/domain/services/department_service.dart';
import '../../../features/department/domain/services/department_service_interface.dart';
import '../../../features/employees/controller/employees_controller.dart';
import '../../../features/employees/domain/domain/employees_repo_interface.dart';
import '../../../features/employees/domain/domain/employees_repo.dart';
import '../../../features/employees/domain/services/employees_service.dart';
import '../../../features/employees/domain/services/employees_service_interface.dart';
import '../../../features/notification/controller/notification_controller.dart';
import '../../../features/notification/domain/domain/notification_repo.dart';
import '../../../features/notification/domain/domain/notification_repo_interface.dart';
import '../../../features/notification/domain/services/notification_service.dart';
import '../../../features/notification/domain/services/notification_service_interface.dart';
import '../../../features/passenger/controller/passenger_controller.dart';
import '../../../features/passenger/domain/domain/passenger_repo_interface.dart';
import '../../../features/passenger/domain/domain/passenger_repo.dart';
import '../../../features/passenger/domain/services/passenger_service.dart';
import '../../../features/passenger/domain/services/passenger_service_interface.dart';
import '../../../features/profile/controller/profile_controller.dart';
import '../../../features/profile/domain/domain/profile_repo_interface.dart';
import '../../../features/profile/domain/domain/profile_repo.dart';
import '../../../features/profile/domain/services/profile_service.dart';
import '../../../features/profile/domain/services/profile_service_interface.dart';
import '../../../features/reserve/controller/reserve_controller.dart';
import '../../../features/reserve/domain/repo/reserve_repo_interface.dart';
import '../../../features/reserve/domain/services/reserve_service.dart';
import '../../../features/reserve/domain/services/reserve_service_interface.dart';
import '../../../features/search/controller/search_controller.dart';
import '../../../features/search/domain/domain/search_repo_interface.dart';
import '../../../features/search/domain/domain/search_repo.dart';
import '../../../features/search/domain/services/search_service.dart';
import '../../../features/search/domain/services/search_service_interface.dart';
import '../../../features/wishlist/controller/wishlist_controller.dart';
import '../../../features/wishlist/domain/domain/wishlist_repo_interface.dart';
import '../../../features/wishlist/domain/domain/wishlist_repo.dart';
import '../../../features/wishlist/domain/services/wishlist_service.dart';
import '../../../features/wishlist/domain/services/wishlist_service_interface.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ✅ Core
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => ConnectivityController());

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
  sl.registerFactory(() => DateTimeProvider());

  // ✅ Auth
  sl.registerLazySingleton<AuthRepositoryInterface>(
    () => AuthRepository(dioClient: sl(), sharedPreferences: sl()),
  );
  sl.registerLazySingleton<AuthServicesInterface>(
    () => AuthServices(authRepositoryInterface: sl()),
  );
  sl.registerFactory(
    () => AuthController(authRepoInterface: sl(), sharedPreferences: sl()),
  );

  // ✅ Home
  sl.registerLazySingleton<HomeRepositoryInterface>(
    () => HomeRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<HomeServicesInterface>(
    () => HomeServices(homeRepositoryInterface: sl()),
  );
  sl.registerFactory(() => HomeController(homeRepoInterface: sl()));

  // ✅ Boats
  sl.registerLazySingleton<BoatsRepositoryInterface>(
    () => BoatsRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<BoatsServiceInterface>(
    () => BoatsService(boatsRepositoryInterface: sl()),
  );
  sl.registerFactory(() => BoatsController(boatsRepositoryInterface: sl()));

  // ✅ Search
  sl.registerLazySingleton<SearchRepositoryInterface>(
    () => SearchRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<SearchServiceInterface>(
    () => SearchService(repository: sl()),
  );
  sl.registerFactory(
    () => SearchResultsController(searchRepositoryInterface: sl()),
  );
  // ✅ Company
  sl.registerLazySingleton<CompanyRepositoryInterface>(
    () => CompanyRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<CompanyServiceInterface>(
    () => CompanyService(repository: sl()),
  );
  sl.registerFactory(() => CompanyController(companyRepositoryInterface: sl()));
  // ✅ Department
  sl.registerLazySingleton<DepartmentRepositoryInterface>(
    () => DepartmentRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<DepartmentServiceInterface>(
    () => DepartmentService(repository: sl()),
  );
  sl.registerFactory(() => DepartmentController(repositoryInterface: sl()));
  // ✅ Employee
  sl.registerLazySingleton<EmployeesRepositoryInterface>(
    () => EmployeesRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<EmployeesServiceInterface>(
    () => EmployeesService(repository: sl()),
  );
  sl.registerFactory(() => EmployeesController(repositoryInterface: sl()));
  // ✅ Wishlist
  sl.registerLazySingleton<WishlistRepositoryInterface>(
    () => WishlistRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<WishlistServiceInterface>(
    () => WishlistService(repository: sl()),
  );
  sl.registerFactory(
    () => WishlistController(wishlistRepositoryInterface: sl()),
  );

  // ✅  BoatsDetails
  sl.registerLazySingleton<BoatDetailsRepositoryInterface>(
    () => BoatDetailsRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<BoatDetailsServiceInterface>(
    () => BoatDetailsService(repository: sl()),
  );
  sl.registerFactory(() => BoatDetailsController(repositoryInterface: sl()));

  // ✅ Reserve
  sl.registerLazySingleton<ReserveRepositoryInterface>(
    () => ReserveRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<ReserveServiceInterface>(
    () => ReserveService(repository: sl()),
  );
  sl.registerFactory(() => ReserveController(repositoryInterface: sl()));
  // ✅ Booking
  sl.registerLazySingleton<BookingRepositoryInterface>(
    () => BookingRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<BookingServiceInterface>(
    () => BookingService(repository: sl()),
  );
  sl.registerFactory(() => BookingController(repositoryInterface: sl()));
  // ✅ Passenger
  sl.registerLazySingleton<PassengerRepositoryInterface>(
    () => PassengerRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<PassengerServiceInterface>(
    () => PassengerService(repository: sl()),
  );
  sl.registerFactory(() => PassengerController(repositoryInterface: sl()));
  // ✅ Profile
  sl.registerLazySingleton<ProfileRepositoryInterface>(
    () => ProfileRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<ProfileServiceInterface>(
    () => ProfileService(repository: sl()),
  );
  sl.registerFactory(() => ProfileController(repositoryInterface: sl()));

  // ✅ Notification
  sl.registerLazySingleton<NotificationRepositoryInterface>(
    () => NotificationRepository(dioClient: sl()),
  );
  sl.registerLazySingleton<NotificationServiceInterface>(
    () => NotificationService(repository: sl()),
  );
  sl.registerFactory(() => NotificationController(repositoryInterface: sl()));
  sl.registerFactory<LocaleCubit>(() => LocaleCubit());
}
