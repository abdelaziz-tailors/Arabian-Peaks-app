import 'package:arabian_peaks_app/helpers/functions/permissions.dart';
import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../localization/controllers/localization_controller.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/widgets/arrow_back_widget.dart';
import '../../../utils/app_constants.dart';
import '../../home/widgets/bottom_nav_bar.dart';
import 'Custom_profile_option.dart';
import 'change_password.dart';
import 'delete_account_screen.dart';

class SettingSectionScreen extends StatefulWidget {
  const SettingSectionScreen({super.key});

  @override
  State<SettingSectionScreen> createState() => _SettingSectionScreenState();
}

class _SettingSectionScreenState extends State<SettingSectionScreen>
    with WidgetsBindingObserver {
  bool _isNotificationsPermissionGranted = false;
  String selectedLanguage = "${getTranslated('english_uk', Get.context!)}";
  int selectedIndex = 0;
  bool en = false;
  bool ar = false;

  @override
  void initState() {
    prefs?.getString('lang') == 'ar' ? selectedIndex = 0 : selectedIndex = 1;
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _checkPermission() async {
    bool granted = await Permissions.isNotificationGranted();
    if (mounted) {
      setState(() {
        _isNotificationsPermissionGranted = granted;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: '${getTranslated('settings', context)}',
      ),
      body: Column(
        spacing: 20,
        children: [
          SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: CustomProfileOption(
                ontap: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) => const ChangePassword(),
                    ),
                  );
                },
                image: Images.mangepasswordicon,
                title: '${getTranslated('mange_password', context)}',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 14),
                    child: Row(
                      spacing: 20,
                      children: [
                        SvgPicture.asset(Images.smallnotificationicon),
                        Text(
                          "${getTranslated('notification', context)}",
                          style: TextStyles().getSupTitleStyle().copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: 10),
                        child: Center(
                          child: GestureDetector(
                            onTap: () async {
                              await Permissions.toggleNotificationsPermission(
                                context,
                              );
                              await _checkPermission();
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 60,
                              height: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color:
                                    _isNotificationsPermissionGranted
                                        ? ColorResources.primaryColor600
                                        : Colors.grey[400],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Thumb with Icon
                                  AnimatedPositioned(
                                    duration: const Duration(milliseconds: 300),
                                    left:
                                        _isNotificationsPermissionGranted
                                            ? 30
                                            : 0,
                                    right:
                                        _isNotificationsPermissionGranted
                                            ? 0
                                            : 30,
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      width: 28,
                                      height: 28,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: Center(
                                        child: Icon(
                                          _isNotificationsPermissionGranted
                                              ? Icons.check
                                              : Icons.close,
                                          color:
                                              _isNotificationsPermissionGranted
                                                  ? ColorResources
                                                      .primaryColor600
                                                  : Colors.red,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: CustomProfileOption(
                ontap:
                    () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16.0),
                        ),
                      ),
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, setSheetState) {
                            return DraggableScrollableSheet(
                              expand: false,
                              initialChildSize: 0.5,
                              maxChildSize: 0.9,
                              minChildSize: 0.3,
                              builder:
                                  (_, controller) =>
                                      _buildFilterUI(controller, setSheetState),
                            );
                          },
                        );
                      },
                    ),
                image: Images.applanguageicon,
                title: '${getTranslated('app_language', context)}',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GestureDetector(
              onTap:
                  () => Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) => const DeleteAccountScreen(),
                    ),
                  ),
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 20,
                          children: [
                            SvgPicture.asset(Images.deleteaccounticon),
                            Text(
                              "${getTranslated('delete_account', context)}",
                              style: TextStyles().getSupTitleStyle().copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xffE3526F),
                              ),
                            ),
                          ],
                        ),
                        ArrowBackWidget(
                          width: 24,
                          height: 24,
                          icon: 'assets/svg/arrow_right.svg',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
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
                  Navigator.pop(context);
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
              "${getTranslated('select_language', context)}",
              style: TextStyles().getTitleStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),

          // Language Selection
          _buildLanguageOption(
            setSheetState,
            "${getTranslated('arabic_ksa', context)}",
            Images.saudiArabiaIcon,
            index: 0,
          ),
          SizedBox(height: 10),
          _buildLanguageOption(
            setSheetState,
            "${getTranslated('english_us', context)}",
            Images.unitedStatesIcon,
            index: 1,
          ),
          SizedBox(height: 10),
          _buildLanguageOption(
            setSheetState,
            "${getTranslated('english_uk', context)}",
            Images.englandIcon,
            index: 2,
          ),
          const Spacer(),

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
                  Provider.of<LocalizationController>(
                    context,
                    listen: false,
                  ).updateHeader(lang);
                  Navigator.pushAndRemoveUntil(
                    context,

                    MaterialPageRoute(
                      builder: (context) => const BottomNavBar(),
                    ),
                    (route) => false,
                  );
                });
              },

              title: '${getTranslated('confirm', context)}',
              color: ColorResources.primaryColor700,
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
