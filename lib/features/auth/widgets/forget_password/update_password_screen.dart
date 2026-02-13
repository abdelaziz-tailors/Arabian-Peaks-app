import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../localization/language_constrants.dart';
import '../../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../../shared/component/button/custom_button.dart';
import '../../../../shared/component/custom_text.dart';
import '../../../../shared/component/inputs/custom_text_form_field_password.dart';
import '../../controller/auth_controller.dart';
import '../../screens/login_screen.dart';


class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar:  CustomAppBar(
          showIcon: true,
          onBackPress: (){
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
          },
          title: "${getTranslated('reset_password', context)}",
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24),
                  CustomText(
                      '${getTranslated('hi', context)}',
                      fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  CustomText(
                    '${getTranslated('new_password_instruction', context)}',
                  ),
                  SizedBox(height: 16),
                   CustomText('${getTranslated('new_password', context)}'),
                  SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    borderColor: Colors.white,
                    hintText: '${getTranslated('enter_new_password', context)}',
                    controller: Provider.of<AuthController>(context, listen: false).passwordUpdate,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated('enter_password', context)}';
                      }
                      if (value.length < 8) {
                        return '${getTranslated('password_min_length', context)}';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                   CustomText('${getTranslated('confirm_new_password', context)}'),
                  SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    borderColor: Colors.white,
                    hintText: '${getTranslated('enter_confirm_password', context)}',
                    controller: Provider.of<AuthController>(context, listen: false).ConfirmPassword,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated('enter_confirm_password', context)}';
                      }
                      if (value != Provider.of<AuthController>(context, listen: false).passwordUpdate.text) {
                        return '${getTranslated('password_mismatch', context)}';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 52),
                  CustomButton(
                    loading: context.watch<AuthController>().isLoading,
                    loadColor: ColorResources.white,
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        Provider.of<AuthController>(context, listen: false).updatePassword(context);
                      }
                    },
                    color: ColorResources.primaryColor2700,
                    borderColor: ColorResources.white,
                    title: '${getTranslated('submit', context)}',
                    textColor: ColorResources.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
