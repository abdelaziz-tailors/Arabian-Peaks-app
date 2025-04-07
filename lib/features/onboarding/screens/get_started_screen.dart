
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:arabian_peaks_app/features/auth/widgets/sinup/signup_screen.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';

import '../../../localization/language_constrants.dart';
import '../../../main.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(Images.onboarding, fit: BoxFit.cover)),
          Positioned.fill(
            child: Container(
              decoration:  BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(
              bottom: 48,
              left: 24,
              right: 24,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${getTranslated('luxury_sea_adventure', context)}',
                  style: TextStyles().getRegularStyle(fontSize: 23).copyWith(
                    color: Colors.white,
                    letterSpacing: 0,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  '${getTranslated('any_boat_any_trip', context)}',
                  style: TextStyles().getTitleStyle(fontSize: 16).copyWith(
                      color: Colors.white
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  onTap: (){
                    Navigator.of(Get.context!).push(MaterialPageRoute(builder: (BuildContext context) =>  SignUpScreen()));
                  },
                  title: '${getTranslated('get_stated', context)}',
                  textColor: Colors.white,
                  color: ColorResources.primaryColor,
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: (){
                    Navigator.of(Get.context!).push(MaterialPageRoute(builder: (BuildContext context) =>  LoginScreen(getStarted: true,)));

                  },
                  child: Center(
                      child: Text(
                          '${getTranslated('login', context)}',
                        style: TextStyles().getRegularStyle().copyWith(
                          color: ColorResources.primaryColor
                        ),

                      ),
                  ),
                )

              ],
            ),
          ),
        ],
      ),
    );
  }
}
