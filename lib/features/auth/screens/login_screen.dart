import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../helpers/velidate_check.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/custom_text_form_field_password.dart';
import '../../../shared/component/inputs/custom_textfield_widget.dart';
import '../../../shared/component/dialog/log_out_confirmation_dialog_widget.dart';
import '../../../utils/custom_themes.dart';
import '../widgets/forget_password/forget_password_screen.dart';
import '../widgets/sinup/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  final bool? getStarted;
  const LoginScreen({super.key, this.getStarted = false});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController? _emailController;
  TextEditingController? _passwordController;
  GlobalKey<FormState>? _formKeyLogin;
  @override
  void initState() {
    super.initState();
    _formKeyLogin = GlobalKey<FormState>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  final FocusNode _emailNode = FocusNode();
  final FocusNode _passNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthController>(context, listen: false);
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) async {
          if (didPop) {
            return;
          }

          final bool shouldLogOut =
              await showCupertinoModalPopup(
                context: context,
                builder: (_) => const LogOutConfirmationDialogWidget(),
              ) ??
              false;

          if (shouldLogOut && context.mounted) {
            Navigator.of(context).pop();
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            title: '${getTranslated("login", context)}',
            showIcon: true,
            isCenterTitle: true,
            onBackPress: () {
              widget.getStarted == true
                  ? Navigator.pop(context)
                  : showCupertinoModalPopup(
                    context: context,
                    builder: (_) => const LogOutConfirmationDialogWidget(),
                  );
            },
          ),
          body: Form(
            key: _formKeyLogin,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24),
                    Text(
                      '${getTranslated('hi_welcome_back', context)}',
                      style: TextStyles().getRegularStyle(),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${getTranslated('We_ve_been_missed', context)}',
                      style: TextStyles().getSupDescriptionStyle(),
                    ),
                    SizedBox(height: 24),
                    CustomText('${getTranslated('email_address', context)}'),
                    SizedBox(height: 8),
                    CustomTextFieldWidget(
                      hintText: getTranslated('email_address', context),
                      labelText: getTranslated('email_address', context),
                      focusNode: _emailNode,
                      nextFocus: _passNode,
                      isRequiredFill: true,
                      inputType: TextInputType.emailAddress,
                      controller: _emailController,
                      showLabelText: true,
                      required: true,
                      validator: (value) => ValidateCheck.validateEmail(value),
                    ),
                    SizedBox(height: 12),
                    CustomText('${getTranslated('password', context)}'),
                    SizedBox(height: 8),
                    CustomTextFormFiledPassword(
                      hintText: getTranslated('enter_password', context),
                      controller: _passwordController,
                      validator:
                          (value) => ValidateCheck.validatePassword(value),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => const ForgetPassWordScreen(),
                              ),
                            );
                          },
                          child: Text(
                            '${getTranslated('forget_password', context)}',
                            style: TextStyles()
                                .getTitleStyle(fontSize: 16)
                                .copyWith(
                                  color: ColorResources.primaryColor2700,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 48),
                    CustomButton(
                      loading: context.watch<AuthController>().isLoginLoading,
                      loadColor: Colors.white,
                      buttonRadius: 16,
                      title: '${getTranslated('sign_in', context)}',
                      textColor: Colors.white,
                      color: ColorResources.primaryColor2700,
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        if (_formKeyLogin!.currentState!.validate()) {
                          provider.login(
                            context,
                            email: _emailController!.text.toLowerCase(),
                            password: _passwordController!.text,
                          );
                        }
                      },
                    ),
                    SizedBox(height: 48),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${getTranslated("don't_have_an_account", context)}',
                          style: TextStyles().getSupTitleStyle(fontSize: 16),
                        ),
                        SizedBox(width: 4),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignUpScreen(),
                              ),
                            );
                          },
                          child: Text(
                            '${getTranslated('sign_up', context)}',
                            style: TextStyles()
                                .getTitleStyle(fontSize: 16)
                                .copyWith(
                                  color: ColorResources.primaryColor2700,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
