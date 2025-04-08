import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../../localization/language_constrants.dart';
import '../../main.dart';
import '../../utils/colors.dart' show ColorResources;
import '../../utils/custom_themes.dart';
import '../../utils/dimensions.dart';
import '../../utils/images.dart';
import 'button/custom_button.dart';

class NoInternetOrDataScreenWidget extends StatelessWidget {
  final bool isNoInternet;
  final Widget? child;
  final String? message;
  final String? icon;
  final bool icCart;
  const NoInternetOrDataScreenWidget({super.key, required this.isNoInternet, this.child, this.message, this.icon,  this.icCart = false});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.all(MediaQuery.of(context).size.height*0.025),
      child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Image.asset(isNoInternet ? Images.noInternet :icon != null? icon! : Images.noData, width: 75),
        if(isNoInternet)
          Text(getTranslated('OPPS', context)!, style: TextStyles().getDisplayBoldStyle().copyWith(fontSize: 30,
              color: Colors.white)),

        const SizedBox(height: Dimensions.paddingSizeDefault),
        Text(isNoInternet ? getTranslated('no_internet_connection', context)! : message != null? getTranslated(message, context)??'' : getTranslated('no_data_found', context)??'',
            textAlign: TextAlign.center, style:TextStyles().getSupDescriptionStyle()),
        const SizedBox(height: 20),
        isNoInternet ? Container(height: 45,
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: ColorResources.getYellow(context)),
          child: TextButton(
            onPressed: () async {
              if(await Connectivity().checkConnectivity() != ConnectivityResult.none) {
                Navigator.pushReplacement(Get.context!, MaterialPageRoute(builder: (_) => child!));
              }
            },
            child: Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(getTranslated('RETRY', context)!, style: TextStyles().getDisplayMediumStyle().copyWith(color: Theme.of(context).highlightColor, fontSize: Dimensions.fontSizeLarge)),
            ),
          ),
        ) : const SizedBox.shrink(),


      ],
      ),
      ),
    );
  }
}
