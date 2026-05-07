import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/helpers/utils/validator.dart';
import '../../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../../core/shared/component/button/custom_button.dart';
import '../../../../core/shared/component/custom_text.dart';
import '../../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../controller/auth_controller.dart';


class ForgetPassWordScreen extends StatefulWidget {
  const ForgetPassWordScreen({super.key});

  @override
  State<ForgetPassWordScreen> createState() => _ForgetPassWordScreenState();
}

class _ForgetPassWordScreenState extends State<ForgetPassWordScreen> {
  final _formKey = GlobalKey<FormState>(); // 🔑 تعريف المفتاح

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          showIcon: true,
         title: context.strings.forget_password_title,
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 24,
                ),
                CustomText(
                  context.strings.hi,
                  color: const Color(0xff2E2E34),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 12),
                CustomText(
                    context.strings.forget_password_instruction,

                ),
                SizedBox(height: 16),
                 CustomText(context.strings.email_address),
                SizedBox(height: 8),
                Consumer<AuthController>(
                  builder: (context, viewModel, child) {
                    return CustomTextFormFiled(
                      validator: Validator.validateEmail,
                      borderColor: Colors.white,
                      hintText: context.strings.enter_email,
                      controller: viewModel.usernameController,
                      // hint: "البريد الالكتروني",
                      textInputType: TextInputType.emailAddress,
                    );
                  },
                ),
                SizedBox(height: 52),
                Consumer<AuthController>(
                  builder: (context, viewModel, child) {
                    return CustomButton(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          viewModel.forgetPassword(context);
                        }
                      },
                      title: context.strings.continue_word,
                      color: ColorResources.primaryColor2700,
                      loading: viewModel.isLoading,
                      loadColor: Colors.white,
                    );
                  },
                ),
                SizedBox(height: 45),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
