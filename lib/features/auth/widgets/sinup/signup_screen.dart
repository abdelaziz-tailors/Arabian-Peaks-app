import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../helpers/validator.dart';
import '../../../../helpers/velidate_check.dart';
import '../../../../localization/language_constrants.dart';
import '../../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../../shared/component/button/custom_button.dart';
import '../../../../shared/component/custom_text.dart';
import '../../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../../shared/component/inputs/custom_text_form_field_password.dart';
import '../../../../shared/widgets/id_phone_validation_screen.dart';
import '../../../../utils/custom_themes.dart';
import '../../../../utils/toast_helper.dart';
import '../../screens/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _isTermsAccepted = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          showIcon: true,
          title: '${getTranslated('sign_up', context)}',
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 24,
                  ),
                   CustomText(
                     '${getTranslated('hi_welcome', context)}',
                     fontWeight: FontWeight.w600,
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  CustomText('${getTranslated('We_ve_been_missed', context)}',
                     ),
                  SizedBox(height: 16),
                   CustomText('${getTranslated('full_name', context)}'),
                  SizedBox(height: 8),
                  CustomTextFormFiled(
                    height: 12,
                    hintText: '${getTranslated('enter_full_name', context)}',
                    textInputType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '${getTranslated('enter_full_name', context)}';
                      } else if (value.length < 2) {
                        return '${getTranslated('name_min_length', context)}';
                      }
                      return null; // Validation passed
                    },
                    controller: Provider.of<AuthController>(context, listen: false)
                        .signupFullNameController,
                    borderColor: Colors.white,
                  ),
                  SizedBox(height: 12),
                   CustomText('${getTranslated('email_address', context)}'),
                  SizedBox(
                    height: 8,
                  ),
                  CustomTextFormFiled(
                    height: 12,
                    hintText: '${getTranslated('enter_email', context)}',
                    textInputType: TextInputType.emailAddress,
                    validator: Validator.validateEmail,
                    controller: Provider.of<AuthController>(context, listen: false)
                        .signupEmailController,
                    borderColor: Colors.white,

                  ),
                  SizedBox(height: 12),
                IDPhoneValidationScreen(controller: Provider.of<AuthController>(context,
                    listen: false)
                    .signupPhoneController,),
                  SizedBox(height: 12),
                   CustomText('${getTranslated('password', context)}'),
                  SizedBox(height: 8),
                  CustomTextFormFiledPassword(
                    hintText: '${getTranslated('enter_password', context)}',
                    height: 12,
                    controller: Provider.of<AuthController>(context, listen: false)
                        .signupPasswordController,
                    borderColor: Colors.white,
                      validator: (value) =>ValidateCheck.validatePassword(value)
                  ),
                  SizedBox(height: 54),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: (){
                          _isTermsAccepted = !_isTermsAccepted ;
                          setState(() {

                          });
                        },
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              width: 1.5
                            )
                          ),
                          child: Visibility(
                              visible: _isTermsAccepted,
                              child: const Icon(Icons.check,size: 20,)),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          TermsAndConditionsDialog.show(
                            context,
                            (agreed) {
                              setState(() {
                                _isTermsAccepted = agreed;
                              });
                            },
                          );
                        },
                        child:  Row(
                          children: [
                            SizedBox(width: 8,),
                            Text(
                              '${getTranslated('agree_with', context)}',
                              style:TextStyles().getTitleStyle(fontSize: 16),),
                            SizedBox(width: 5,),
                            Text(
                              '${getTranslated('terms_conditions', context)}',
                              style:TextStyles().getTitleStyle(fontSize: 16).copyWith(
                                color: ColorResources.primaryColor2700
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),

                  Consumer<AuthController>(
                    builder: (_, viewModel, __) {
                      return CustomButton(
                        loading: Provider.of<AuthController>(context).isLoading &&
                            viewModel.countries.isNotEmpty,
                        onTap: () {
                          _isTermsAccepted
                              ? () {
                                  if (_formKey.currentState!.validate()) {
                                    // Perform signup logic here
                                    Provider.of<AuthController>(listen: false, context)
                                        .signUp(context);

                                  }
                                }
                              : ToastHelper.showError(
                                  'Please Agree with Terms & Condition');
                          if (_formKey.currentState!.validate() && _isTermsAccepted) {
                            Provider.of<AuthController>(listen: false, context)
                                .signUp(context);
                          }
                        },
                        title: '${getTranslated('sign_up', context)}',
                        color: ColorResources.primaryColor700,
                      );
                    }
                  ),

                   SizedBox(height: 52),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${getTranslated('already_have_an_account', context)}',
                        style: TextStyles().getSupTitleStyle(fontSize: 16),
                      ),
                      SizedBox(width: 4,),
                      GestureDetector(
                        onTap: (){
                         Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false , ) ;
                        },
                        child: Text(
                          '${getTranslated('sign_in', context)}',
                          style:TextStyles().getSupTitleStyle(fontSize: 16).copyWith(
                            color: ColorResources.primaryColor2700
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 52),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class TermsAndConditionsDialog {
  static Future<void> show(BuildContext context, Function(bool) onAgree) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title:  Text(
            '${getTranslated('terms_conditions', context)}',
            style: TextStyles().getTitleStyle(),
          ),
          content:  Consumer<ProfileController>(builder: (context, viewModel, child) {
            return SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding:EdgeInsets.symmetric(
                    horizontal: 16
                ),
                child: Text(
                    style:
                    TextStyles().getSupDescriptionStyle(),
                    viewModel.termsAndConditionsModel?.data.description ?? ''),
              ),
            );
          }),
          actions: [
            TextButton(
              onPressed: () {
                onAgree(true);
                Navigator.pop(context);
              },
              child:  Text('${getTranslated('submit', context)}'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:  Text('${getTranslated('cancel', context)}'),
            ),
          ],
        );
      },
    );
  }
}
