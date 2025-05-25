import 'package:arabian_peaks_app/features/auth/widgets/forget_password/forget_password_screen.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/shared/component/inputs/customTextFormFieldPassword.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../utils/custom_themes.dart';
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
  // Map to store the status of each validation criterion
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

  // Update password criteria in real-time
  void _updatePasswordCriteria(String? value) {
    setState(() {
      _passwordCriteria['at_least_8_chars'] = value != null && value.length >= 8;
      _passwordCriteria['contains_uppercase'] = value != null && RegExp(r'[A-Z]').hasMatch(value);
      _passwordCriteria['contains_lowercase'] = value != null && RegExp(r'[a-z]').hasMatch(value);
      _passwordCriteria['contains_numbers'] = value != null && RegExp(r'\d').hasMatch(value);
      _passwordCriteria['contains_punctuation'] = value != null && RegExp(r'[@$!%*?&]').hasMatch(value);
      _passwordCriteria['no_sensitive_info'] =
          value != null && (value.isEmpty || value != _oldPasswordController.text);
    });
  }

  // Password complexity validation
  String? _validateNewPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return getTranslated('password_is_required', context) ?? 'Password is required';
    }
    if (value.length < 8) {
      return getTranslated('password_too_short', context) ?? 'Password must be at least 8 characters';
    }
    if (value == _oldPasswordController.text) {
      return getTranslated('password_must_not_match_old_password', context) ??
          'Password must not match the old password';
    }
    return null;
  }

  // Confirm password validation
  String? _validateConfirmPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return getTranslated('password_is_required', context) ?? 'Password is required';
    }
    if (value != _newPasswordController.text) {
      return getTranslated('password_mismatch', context) ?? 'Passwords do not match';
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Provider.of<ProfileController>(context, listen: false).changePassword(context, currentPassword: _oldPasswordController.text, newPassword: _newPasswordController.text, confirmPassword: _confirmPasswordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: getTranslated('password_manger', context) ?? 'Password Manager',
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              flex: 10,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [

                  Text(
                   '${getTranslated('change_password', context)}',
                    style: TextStyles().getRegularStyle().copyWith(),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '${getTranslated('change_password_description', context)}',
                    style: TextStyles().getSupTitleStyle().copyWith(),
                  ),
                  SizedBox(height: 16),
                  CustomText(getTranslated('old_password', context) ?? 'Old Password'),
                  const SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    hintText: getTranslated('enter_old_password', context) ?? 'Enter old password',
                    controller: _oldPasswordController,
                    validator: (val) =>
                    val!.isEmpty ? getTranslated('password_is_required', context) ?? 'Password is required' : null,
                    onChanged: (value) {
                      _updatePasswordCriteria(_newPasswordController.text);
                    },
                  ),
                  const SizedBox(height: 12),
                  CustomText(getTranslated('new_password', context) ?? 'New Password'),
                  const SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    hintText: getTranslated('enter_new_password', context) ?? 'Enter new password',
                    controller: _newPasswordController,
                    validator: (val) => _validateNewPassword(val, context),
                    onChanged: (value) {
                      _updatePasswordCriteria(value);
                      _formKey.currentState?.validate();
                    },
                  ),
                  // const SizedBox(height: 12),
                  // // Password validation criteria UI
                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: [
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('at_least_8_chars', context) ?? 'At least 8 characters long',
                  //       _passwordCriteria['at_least_8_chars']!,
                  //     ),
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('contains_uppercase', context) ?? 'Contains uppercase letters',
                  //       _passwordCriteria['contains_uppercase']!,
                  //     ),
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('contains_lowercase', context) ?? 'Contains lowercase letters',
                  //       _passwordCriteria['contains_lowercase']!,
                  //     ),
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('contains_numbers', context) ?? 'Contains numbers',
                  //       _passwordCriteria['contains_numbers']!,
                  //     ),
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('contains_punctuation', context) ?? 'Contains punctuation',
                  //       _passwordCriteria['contains_punctuation']!,
                  //     ),
                  //     _buildValidationRow(
                  //       context,
                  //       getTranslated('no_sensitive_info', context) ?? 'Does not contain sensitive info',
                  //       _passwordCriteria['no_sensitive_info']!,
                  //     ),
                  //   ],
                  // ),
                  const SizedBox(height: 12),
                  CustomText(getTranslated('confirm_new_password', context) ?? 'Confirm New Password'),
                  const SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    hintText: getTranslated('enter_confirm_password', context) ?? 'Confirm new password',
                    controller: _confirmPasswordController,
                    validator: (val) => _validateConfirmPassword(val, context),
                  ),
                  SizedBox(height: 16),
                  Container(
                    alignment: AlignmentDirectional.centerStart,
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ForgetPassWordScreen()));
                      },
                      child: CustomText(
                        color: ColorResources.primaryColor2700,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        getTranslated('forget_password', context) ?? 'Forget Password',
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  LogoutAllDevicesRow()

                ],
              ),
            ),
            Divider(color: Colors.grey.shade300,thickness: 1,),
            SizedBox(height: 12),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomButton(
                loading: context.watch<ProfileController>().isLoading,
                loadColor: Colors.white,
                onTap: () => _submit(),
                title: getTranslated('change_password', context),
                textColor: Colors.white,
                color: _oldPasswordController.text.isNotEmpty && _newPasswordController.text.isNotEmpty ? ColorResources.primaryColor2700 : ColorResources.primaryLightColor,
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Helper method to build each validation row
  Widget _buildValidationRow(BuildContext context, String label, bool isValid) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: isValid ? ColorResources.primaryColor2700 : Colors.grey,
            size: 20,
          ),
          const SizedBox(width: 8),
          CustomText(
            label,
            color: isValid ? ColorResources.primaryColor2700 : Colors.grey,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}