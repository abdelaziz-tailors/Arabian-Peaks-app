import 'package:arabian_peaks_app/features/auth/widgets/forget_password/forget_password_screen.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/core/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/core/shared/component/inputs/custom_text_form_field_password.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';

import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import 'logout_all_devices_row.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final Map<String, bool> _passwordCriteria = {
    'at_least_8_chars': false,
    'contains_uppercase': false,
    'contains_lowercase': false,
    'contains_numbers': false,
    'contains_punctuation': false,
    'no_sensitive_info': false,
  };

  @override
  void initState() {
    _oldPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
    super.initState();
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _updatePasswordCriteria(String? value) {
    setState(() {
      _passwordCriteria['at_least_8_chars'] = value != null && value.length >= 8;
      _passwordCriteria['contains_uppercase'] = value != null && RegExp(r'[A-Z]').hasMatch(value);
      _passwordCriteria['contains_lowercase'] = value != null && RegExp(r'[a-z]').hasMatch(value);
      _passwordCriteria['contains_numbers'] = value != null && RegExp(r'\d').hasMatch(value);
      _passwordCriteria['contains_punctuation'] = value != null && RegExp(r'[@$!%*?&]').hasMatch(value);
      _passwordCriteria['no_sensitive_info'] = value != null && value != _oldPasswordController.text;
    });
  }

  String? _validateNewPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return context.strings.password_is_required;
    }
    if (value.length < 8) {
      return context.strings.password_too_short;
    }
    if (value == _oldPasswordController.text) {
      return context.strings.password_must_not_match_old_password;
    }
    return null;
  }

  String? _validateConfirmPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return context.strings.password_is_required;
    }
    if (value != _newPasswordController.text) {
      return context.strings.password_mismatch;
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Provider.of<ProfileController>(context, listen: false).changePassword(
        context,
        currentPassword: _oldPasswordController.text,
        newPassword: _newPasswordController.text,
        confirmPassword: _confirmPasswordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: context.strings.password_manger,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Text(
                    context.strings.change_password,
                    style: TextStyles().getRegularStyle(),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    context.strings.change_password_description,
                    style: TextStyles().getSupTitleStyle(),
                  ),

                  const SizedBox(height: 16),

                  CustomText(context.strings.old_password),
                  const SizedBox(height: 8),

                  CustomTextFormFiledPassword(
                    hintText: context.strings.enter_old_password,
                    controller: _oldPasswordController,
                    validator: (val) =>
                    val!.isEmpty ? context.strings.password_is_required : null,
                    onChanged: (value) {
                      _updatePasswordCriteria(_newPasswordController.text);
                    },
                  ),

                  const SizedBox(height: 12),

                  CustomText(context.strings.new_password),
                  const SizedBox(height: 8),

                  CustomTextFormFiledPassword(
                    hintText: context.strings.enter_new_password,
                    controller: _newPasswordController,
                    validator: (val) => _validateNewPassword(val, context),
                    onChanged: (value) {
                      _updatePasswordCriteria(value);
                      _formKey.currentState?.validate();
                    },
                  ),

                  const SizedBox(height: 12),

                  CustomText(context.strings.confirm_new_password),
                  const SizedBox(height: 8),

                  CustomTextFormFiledPassword(
                    hintText: context.strings.enter_confirm_password,
                    controller: _confirmPasswordController,
                    validator: (val) => _validateConfirmPassword(val, context),
                  ),

                  const SizedBox(height: 16),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ForgetPassWordScreen(),
                        ),
                      );
                    },
                    child: CustomText(
                      context.strings.forget_password,
                      color: ColorResources.primaryColor2700,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const LogoutAllDevicesRow(),
                ],
              ),
            ),

            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                loading: context.watch<ProfileController>().isLoading,
                loadColor: Colors.white,
                onTap: _submit,
                title: context.strings.change_password,
                textColor: Colors.white,
                color: ColorResources.primaryColor2700,
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}