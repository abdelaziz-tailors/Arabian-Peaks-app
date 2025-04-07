import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../helpers/validator.dart';
import '../../../../localization/language_constrants.dart';
import '../../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../../shared/component/button/custom_button.dart';
import '../../../../shared/component/custom_text.dart';
import '../../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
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
         title: '${getTranslated('forget_password_title', context)}',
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
                  '${getTranslated('hi', context)}',
                  color: const Color(0xff2E2E34),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 12),
                CustomText(
                    '${getTranslated('forget_password_instruction', context)}',

                ),
                SizedBox(height: 16),
                 CustomText('${getTranslated('email_address', context)}'),
                SizedBox(height: 8),
                Consumer<AuthController>(
                  builder: (context, viewModel, child) {
                    return CustomTextFormFiled(
                      validator: Validator.validateEmail,
                      borderColor: Colors.white,
                      hintText: '${getTranslated('enter_email', context)}',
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
                      title: '${getTranslated('continue', context)}',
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
