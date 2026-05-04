import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../../../core/helpers/utils/colors.dart' show ColorResources;
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/dimensions.dart';
import '../../../core/helpers/utils/images.dart';

class NoInternetOrDataScreenWidget extends StatelessWidget {
  final bool isNoInternet;
  final Widget? child;
  final String? message;
  final String? icon;
  final bool icCart;
  const NoInternetOrDataScreenWidget({
    super.key,
    required this.isNoInternet,
    this.child,
    this.message,
    this.icon,
    this.icCart = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.025),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isNoInternet
                  ? Images.noInternet
                  : icon != null
                  ? icon!
                  : Images.noData,
              width: 75,
            ),
            if (isNoInternet)
              Text(
                context.strings.oops,
                style: TextStyles().getDisplayBoldStyle().copyWith(
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),

            const SizedBox(height: Dimensions.paddingSizeDefault),
            Text(
              isNoInternet
                  ? context.strings.no_internet_connection
                  : message != null
                  ? ''
                  : context.strings.no_data_found,
              textAlign: TextAlign.center,
              style: TextStyles().getSupDescriptionStyle(),
            ),
            const SizedBox(height: 20),
            isNoInternet
                ? Container(
                  height: 45,
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: ColorResources.getYellow(context),
                  ),
                  child: TextButton(
                    onPressed: () async {
                      if (await Connectivity().checkConnectivity() !=
                          ConnectivityResult.none) {
                        Navigator.pushReplacement(
                          Get.context!,
                          MaterialPageRoute(builder: (_) => child!),
                        );
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      alignment: Alignment.center,
                      child: Text(
                        context.strings.retry,
                        style: TextStyles().getDisplayMediumStyle().copyWith(
                          color: Theme.of(context).highlightColor,
                          fontSize: Dimensions.fontSizeLarge,
                        ),
                      ),
                    ),
                  ),
                )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
