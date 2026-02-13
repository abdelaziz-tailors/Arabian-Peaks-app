import 'dart:developer';
import 'package:arabian_peaks_app/app.dart';
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:arabian_peaks_app/features/home/widgets/bottom_nav_bar.dart';
import 'package:arabian_peaks_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:arabian_peaks_app/features/splash/splash_screen.dart';
import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app_data.dart';
import 'features/auth/controller/auth_controller.dart';
import 'localization/controllers/localization_controller.dart';
import 'localization/language_constrants.dart';

class AppLoader extends StatefulWidget {
  const AppLoader({super.key});

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader>
    with SingleTickerProviderStateMixin {
  final _isSplashScreenVisible = ValueNotifier(true);

  final _data = ValueNotifier<AppData?>(null);

  late final _controller = SplashScreen.createController(this);

  Future<void>? _loader;
  bool? firstTime;
  bool? onboarding;
  bool? token;
  String selectedLanguage = "${getTranslated('english_uk', Get.context!)}";
  int selectedIndex = 0;
  bool en = false;
  bool ar = false;

  @override
  void initState() {
    super.initState();
    Provider.of<AuthController>(context, listen: false).getUserToken() == ''
        ? token = false
        : token = true;
    log("token $token");
    _controller.addStatusListener((AnimationStatus status) {
      _isSplashScreenVisible.value = !status.isCompleted;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loader ??= _load(context);
  }

  @override
  void dispose() {
    _isSplashScreenVisible.dispose();
    _data.dispose();
    _controller.dispose();

    super.dispose();
  }

  Future<void> _load(BuildContext context) async {
    await Future<void>.delayed(const Duration(milliseconds: 1000));

    _data.value = const AppData();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _controller.forward().ignore();
    });
    prefs?.getString('lang') == 'ar' ? selectedIndex = 0 : selectedIndex = 1;
    if (!context.mounted) return;
    Provider.of<AuthController>(context, listen: false).getCountry(context);
    Provider.of<LocalizationController>(
      context,
      listen: false,
    ).updateHeader('${prefs?.getString('lang')}');
    Provider.of<LocalizationController>(context, listen: false).setLanguage(
      Locale(
        AppConstants.languages[selectedIndex].languageCode!,
        AppConstants.languages[selectedIndex].countryCode,
      ),
      '${prefs?.getString('lang')}',
    );
    prefs?.getBool('firstTime') == null ? firstTime = false : firstTime = true;
    prefs?.getBool('Onboarding') == null
        ? onboarding = false
        : onboarding = true;
    Provider.of<AuthController>(context, listen: false).getUserToken() == ''
        ? token = false
        : token = true;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Consumer<LocalizationController>(
        builder: (context, localizationController, _) {
          final isArabic = localizationController.locale.languageCode == 'ar';

          return Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                ValueListenableBuilder(
                  valueListenable: _data,
                  builder: (context, data, _) {
                    if (data == null) {
                      return const SizedBox.shrink();
                    } else {
                      return firstTime == true
                          ? onboarding == true
                              ? token == true
                                  ? BottomNavBar()
                                  : LoginScreen()
                              : OnboardingScreen()
                          : App(data: data);
                    }
                  },
                ),
                ValueListenableBuilder(
                  valueListenable: _isSplashScreenVisible,
                  builder: (context, isSplashScreenVisible, splashScreen) {
                    if (isSplashScreenVisible) {
                      return splashScreen!;
                    }
                    return const SizedBox.shrink();
                  },
                  child: SplashScreen(controller: _controller),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
