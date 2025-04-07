import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../../shared/component/button/custom_button.dart';
import '../../../../utils/custom_themes.dart';
import '../../../../utils/dimensions.dart';
import '../../screens/login_screen.dart';

class NewPasswordConfirmedSuccessful extends StatelessWidget {
  const NewPasswordConfirmedSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(height: 30),
                CircleAvatar(
                  maxRadius: 35,
                  backgroundColor: const Color(0xffE3F0FB),
                  child: CircleAvatar(
                    maxRadius: 25,
                    backgroundColor: ColorResources.primaryColor2700,
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Text(
                  'Congratulations!',
                  style: TextStyles().getRegularStyle()
                      .copyWith(color: ColorResources.primaryColor700),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      Dimensions.paddingSizeLarge,
                      13,
                      Dimensions.paddingSizeLarge,
                      0),
                  child: Text(
                      'You have successfully confirm your new password. please use your new password when logging in',
                      style: TextStyles().getSupDescriptionStyle().copyWith(),
                      textAlign: TextAlign.center),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: CustomButton(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()) , (route) => false);
                    },
                    title: 'Get Started',
                    textColor: Colors.white,
                    color: ColorResources.primaryColor2700,
                  ),
                ),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
