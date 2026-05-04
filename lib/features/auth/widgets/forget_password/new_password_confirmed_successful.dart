import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../../core/shared/component/button/custom_button.dart';
import '../../../../core/helpers/utils/custom_themes.dart';
import '../../../../core/helpers/utils/dimensions.dart';
import '../../screens/login_screen.dart';

class NewPasswordConfirmedSuccessful extends StatelessWidget {
  final void Function()? onTap;
  const NewPasswordConfirmedSuccessful({super.key, this.onTap});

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
                  context.strings.congratulations,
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
                    context.strings.congratulations_successfully,
                      style: TextStyles().getSupDescriptionStyle().copyWith(),
                      textAlign: TextAlign.center),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: CustomButton(
                    onTap: onTap?? ()  {
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()) , (route) => false);
                    },
                    title: context.strings.get_started,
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
