import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class InternetConnectionScreen extends StatelessWidget {
  const InternetConnectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ColorResources.primaryColor,
              ColorResources.primaryLightColor,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: ColorResources.white, width: 6),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: SvgPicture.asset(
                    'assets/svg/wifi-off.svg',
                    height: 100,
                    width: 100,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            Center(
              child: Text(
                context.strings.no_internet_connection,
                style: TextStyles().getTitleStyle(fontSize: 16).colorWhite(),
              ),
            ),
            SizedBox(height: 24),
            Center(
              child: Text(
                textAlign: TextAlign.center,
                context.strings.please_make_sure_your_internet_service_is_available_and_try_again,
                style: TextStyles().getSupTitleStyle(fontSize: 16).colorWhite(),
              ),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                onTap: () async {
                  // تحقق من الاتصال بالإنترنت
                  ConnectivityResult result =
                      await Connectivity().checkConnectivity();

                  if (result != ConnectivityResult.none && context.mounted) {
                    // إذا كان هناك اتصال، أغلق شاشة الاتصال المفقود
                    Navigator.of(context).pop();
                  } else {
                    // إذا كان لا يزال الاتصال مفقودًا، عرض رسالة أو ترك الشاشة مفتوحة
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'No internet connection. Please try again later.',
                          ),
                        ),
                      );
                    }
                  }
                },
                title: context.strings.try_again,
                textColor: Colors.white,
                color: ColorResources.primaryColor,
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
