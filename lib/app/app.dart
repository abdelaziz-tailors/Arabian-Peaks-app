import 'dart:async';
import 'package:arabian_peaks_app/core/helpers/localization/gen_l10n/app_localizations.dart';
import 'package:arabian_peaks_app/core/helpers/localization/locale_cubit.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:arabian_peaks_app/core/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'app_data.dart';
import '../features/auth/controller/auth_controller.dart';
import 'main.dart';

class App extends StatefulWidget {
  const App({required this.data, super.key});

  final AppData data;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  int _selectedLanguageIndex = 0;

  // ─── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _listenToConnectivity();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showLanguagePicker());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _selectedLanguageIndex = context.isArabic ? 0 : 1;
    Provider.of<AuthController>(context, listen: false).getCountry(context);
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  // ─── Connectivity ─────────────────────────────────────────────────────────

  void _listenToConnectivity() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      ConnectivityResult result,
    ) {
      if (!mounted) return;

      final isConnected =
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile;

      if (isConnected) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: isConnected ? Colors.green : Colors.red,
          duration: Duration(seconds: isConnected ? 3 : 6000),
          content: Text(
            isConnected
                ? context.strings.connected
                : context.strings.no_connection,
            textAlign: TextAlign.center,
          ),
        ),
      );
    });
  }

  // ─── Language Picker ──────────────────────────────────────────────────────

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xffF5F5F5),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder:
          (_) => StatefulBuilder(
            builder:
                (_, setSheetState) => DraggableScrollableSheet(
                  expand: false,
                  initialChildSize: 0.55,
                  maxChildSize: 0.9,
                  minChildSize: 0.3,
                  builder:
                      (_, scrollController) => _LanguagePickerSheet(
                        scrollController: scrollController,
                        selectedIndex: _selectedLanguageIndex,
                        onSelect: (index) {
                          setSheetState(() => _selectedLanguageIndex = index);
                        },
                        onConfirm: _onLanguageConfirmed,
                      ),
                ),
          ),
    );
  }

  Future<void> _onLanguageConfirmed() async {
    final localeCubit = LocaleCubit.get(context);
    final navigator = Navigator.of(context);

    _selectedLanguageIndex == 0
        ? localeCubit.toArabic()
        : localeCubit.toEnglish();

    prefs?.setBool('firstTime', true);

    if (mounted) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
        (route) => false,
      );
    }
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder:
          (_, locale) => MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: Image.asset('assets/images/logo.png', height: 70),
              ),
            ),
          ),
    );
  }
}

// ─── Language Picker Sheet (widget منفصل) ─────────────────────────────────────

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet({
    required this.scrollController,
    required this.selectedIndex,
    required this.onSelect,
    required this.onConfirm,
  });

  final ScrollController scrollController;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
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
          const SizedBox(height: 12),

          // Close button
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: SystemNavigator.pop,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: ColorResources.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset('assets/svg/CloseIcon.svg'),
              ),
            ),
          ),

          // Title
          Center(
            child: Text(
              context.strings.select_language,
              style: TextStyles().getTitleStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),

          // Language options
          _LanguageOption(
            label: 'العربية',
            image: Images.saudiArabiaIcon,
            isSelected: selectedIndex == 0,
            onTap: () => onSelect(0),
          ),
          const SizedBox(height: 10),
          _LanguageOption(
            label: 'English',
            image: Images.unitedStatesIcon,
            isSelected: selectedIndex == 1,
            onTap: () => onSelect(1),
          ),
          const SizedBox(height: 24),

          // Confirm button
          CustomButton(
            onTap: onConfirm,
            title: context.strings.confirm,
            color: ColorResources.primaryColor2700,
            textColor: ColorResources.white,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}

// ─── Language Option Item ─────────────────────────────────────────────────────

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String image;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: ColorResources.white,
          border: Border.all(
            color:
                isSelected
                    ? ColorResources.primaryColor700
                    : Colors.grey.shade100,
            width: 2,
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
                  isSelected
                      ? ColorResources.primaryColor700
                      : Colors.transparent,
              child: Icon(
                Icons.check,
                size: 20,
                color: isSelected ? Colors.white : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
