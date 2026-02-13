import 'dart:async';

import 'package:arabian_peaks_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:arabian_peaks_app/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'app_data.dart';
import 'features/auth/controller/auth_controller.dart';
import 'localization/controllers/localization_controller.dart';
import 'localization/language_constrants.dart';
import 'main.dart';
import 'utils/app_constants.dart';

class App extends StatefulWidget {
  const App({required this.data, super.key});

  final AppData data;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late StreamSubscription<ConnectivityResult> _onConnectivityChanged;
  String selectedLanguage = "${getTranslated('english_uk', Get.context!)}";
  int selectedIndex = 0;
  bool en = false;
  bool ar = false;

  @override
  void initState() {
    super.initState();
    prefs?.getString('lang') == 'ar' ? selectedIndex = 0 : selectedIndex = 1;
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
    controller = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onConnectivityChanged = Connectivity().onConnectivityChanged.listen((
        ConnectivityResult result,
      ) {
        bool isNotConnected =
            result != ConnectivityResult.wifi &&
            result != ConnectivityResult.mobile;
        if (mounted) {
          isNotConnected
              ? const SizedBox()
              : ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: isNotConnected ? Colors.red : Colors.green,
              duration: Duration(seconds: isNotConnected ? 6000 : 3),
              content: Text(
                isNotConnected
                    ? getTranslated('no_connection', context)!
                    : getTranslated('connected', context)!,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
      });

      showModalBottomSheet(
        context: context,
        backgroundColor: const Color(0xffF5F5F5),
        isScrollControlled: true,
        isDismissible: false, // Always enabled
        enableDrag: false, // Prevent accidental closing
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
        ),
        builder: (context) {
          return StatefulBuilder(
            builder: (context, setSheetState) {
              return DraggableScrollableSheet(
                expand: false,
                initialChildSize: 0.55,
                maxChildSize: 0.9,
                minChildSize: 0.3,
                builder:
                    (_, controller) =>
                        _buildFilterUI(controller, setSheetState),
              );
            },
          );
        },
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
    _onConnectivityChanged.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Image.asset('assets/images/Logo-(10 1.png', height: 70),
        ),
      ),
    );
  }

  Widget _buildFilterUI(
    ScrollController controller,
    void Function(void Function()) setSheetState,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 72,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: ColorResources.primaryColor2700,
              ),
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Container(),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  SystemNavigator.pop();
                }, // Keeps it always enabled
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ColorResources.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SvgPicture.asset('assets/svg/CloseIcon.svg'),
                ),
              ),
            ],
          ),

          Center(
            child: Text(
              '${getTranslated('select_language', context)}',
              style: TextStyles().getTitleStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),

          // Language Selection
          _buildLanguageOption(
            setSheetState,
            '${getTranslated('arabic_ksa', context)}',
            Images.saudiArabiaIcon,
            index: 0,
          ),
          SizedBox(height: 10),
          _buildLanguageOption(
            setSheetState,
            '${getTranslated('english_us', context)}',
            Images.unitedStatesIcon,
            index: 1,
          ),
          SizedBox(height: 10),
          _buildLanguageOption(
            setSheetState,
            '${getTranslated('english_uk', context)}',
            Images.englandIcon,
            index: 2,
          ),
          SizedBox(height: 24),
          Center(
            child: CustomButton(
              onTap: () {
                setState(() {
                  var lang =
                      selectedIndex == 0
                          ? 'ar'
                          : selectedIndex == 1
                          ? 'en'
                          : 'en';
                  Provider.of<LocalizationController>(
                    context,
                    listen: false,
                  ).setLanguage(
                    Locale(
                      AppConstants.languages[selectedIndex].languageCode!,
                      AppConstants.languages[selectedIndex].countryCode,
                    ),
                    lang,
                  );
                  prefs?.setString('lang', lang);
                  prefs?.setBool('firstTime', true);
                  Provider.of<LocalizationController>(
                    context,
                    listen: false,
                  ).updateHeader(lang);
                  Navigator.pushAndRemoveUntil(
                    Get.context!,
                    MaterialPageRoute(builder: (_) => OnboardingScreen()),
                    (route) => false,
                  );
                });
              },
              title: '${getTranslated('confirm', context)}',
              color: ColorResources.primaryColor2700,
              textColor: ColorResources.white,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(
    void Function(void Function()) setSheetState,
    String label,
    String image, {
    index,
  }) {
    return GestureDetector(
      onTap: () {
        setSheetState(() {
          selectedLanguage = label;
          selectedIndex = index;
        });
      },
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: ColorResources.white,
          border: Border.all(
            color:
                selectedIndex == index
                    ? ColorResources.primaryColor700
                    : Colors.grey.shade100,
            width: 2, // Highlight selected language
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(image, width: 24, height: 24),
                const SizedBox(width: 8),
                Text(label, style: TextStyles().getSupTitleStyle(fontSize: 16)),
              ],
            ),
            CircleAvatar(
              radius: 12,
              backgroundColor:
                  selectedIndex == index
                      ? ColorResources.primaryColor700
                      : Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Icon(
                  Icons.check,
                  size: 20,
                  color:
                      selectedIndex == index
                          ? Colors.white
                          : Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
