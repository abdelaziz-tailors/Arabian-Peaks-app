import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../../core/shared/component/button/custom_button.dart';
import '../../../../core/shared/component/custom_text.dart';
import '../../../../core/shared/component/inputs/custom_text_form_field_password.dart';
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
          title: context.strings.reset_password,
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
                      context.strings.hi,
                      fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  CustomText(
                    context.strings.new_password_instruction,
                  ),
                  SizedBox(height: 16),
                   CustomText(context.strings.new_password),
                  SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    borderColor: Colors.white,
                    hintText: context.strings.enter_new_password,
                    controller: Provider.of<AuthController>(context, listen: false).passwordUpdate,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.strings.enter_password;
                      }
                      if (value.length < 8) {
                        return context.strings.password_min_length;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                   CustomText(context.strings.confirm_new_password),
                  SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    borderColor: Colors.white,
                    hintText: context.strings.enter_confirm_password,
                    controller: Provider.of<AuthController>(context, listen: false).confirmPassword,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.strings.enter_confirm_password;
                      }
                      if (value != Provider.of<AuthController>(context, listen: false).passwordUpdate.text) {
                        return context.strings.password_mismatch;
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
                    title: context.strings.submit,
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
