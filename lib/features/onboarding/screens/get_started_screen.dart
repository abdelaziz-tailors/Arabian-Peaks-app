
import 'package:arabian_peaks_app/features/auth/screens/login_screen.dart';
import 'package:arabian_peaks_app/features/auth/widgets/sinup/signup_screen.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:flutter/material.dart';

import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../app/main.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';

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
                  context.strings.luxury_sea_adventure,
                  style: TextStyles().getRegularStyle(fontSize: 23).copyWith(
                    color: Colors.white,
                    letterSpacing: 0,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  context.strings.any_boat_any_trip,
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
                  title: context.strings.get_stated,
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
                          context.strings.login,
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
