import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../utils/custom_themes.dart';


class OtpScreen extends StatefulWidget {
  final String email ;
  final bool isSignUp ;
  const OtpScreen({super.key, required this.email,  this.isSignUp = false});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController timerController;
  static const int countdownDuration = 60;
  bool showResendText = false;
  int levelClock = 60;

  @override
  void initState() {
    super.initState();
    Provider.of<AuthController>(context, listen: false).pinController.clear() ;
    Provider.of<AuthController>(context, listen: false).signupEmailController.text = widget.email ;
    Provider.of<AuthController>(context, listen: false).usernameController.text = widget.email ;
    timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: countdownDuration),
    )..forward();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: levelClock),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    timerController.dispose();
    _controller.dispose();
    super.dispose();
  }
  final _formKey = GlobalKey<FormState>(); // 🔑 تعريف المفتاح

  @override
  Widget build(BuildContext context) {
    final pinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyles().getRegularStyle().copyWith(

      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1),
            offset: Offset(0, 3), // ظل من الأسفل
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

      ),
    );
    final authController = Provider.of<AuthController>(context, listen: false);
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          titleWidget: Center(
              child: Padding(
                padding: EdgeInsetsDirectional.only(top: 5),
                child: Text('${getTranslated('verification_code', context)}',
                    style: TextStyles().getSupTitleStyle()),
              )),
          showIcon: true,
          isCenterTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                const SizedBox(height: 20),
                 Text(
                  '${getTranslated('hi', context)}',
                  style:TextStyles().getTitleStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                 Text(
                  '${getTranslated('enter_verification_code', context)}',
                   style:TextStyles().getSupDescriptionStyle(),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.email,
                  style:TextStyles().getSupTitleStyle(fontSize: 16).copyWith(
                    color: ColorResources.primaryColor2700
                  ),
                ),
                const SizedBox(height: 12),

                Center(
                  child: Text(
                    "Default OTP is :1234",
                    style:TextStyles().getSupTitleStyle(fontSize: 16).copyWith(
                      color: ColorResources.primaryColor2700
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 13),
                      child: Countdown(
                        animation: StepTween(begin: countdownDuration, end: 0).animate(timerController),
                        onCountdownComplete: () {
                          setState(() {
                            showResendText = true;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Center(
                  child:Directionality(
                    textDirection: TextDirection.ltr,
                    child: Pinput(
                      length: 4,
                      controller: authController.pinController,
                      defaultPinTheme: pinTheme,
                      focusedPinTheme: PinTheme(
                        width: 56,
                        height: 56,
                        textStyle: TextStyles().getRegularStyle().copyWith(

                        ),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha:0.1),
                              offset: Offset(0, 3), // ظل من الأسفل
                              blurRadius: 24,
                              spreadRadius: 0,
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: ColorResources.primaryColor2700),
                        ),
                      ),
                      validator: (pin) {
                        if (pin == null || pin.length < 4) {
                          return '${getTranslated('enter_4_digits', context)}';
                        }
                        return null;
                      },
                      onCompleted: (pin) => debugPrint('Completed: $pin'),
                    ),
                  )
                  ,
                ),

                 SizedBox(height: 52),
                Consumer<AuthController>(
                  builder: (context, viewModel, child) {
                    return CustomButton(
                      loadColor: Colors.white,
                      loading: viewModel.isLoading,
                      title: '${getTranslated('verify', context)}',
                        textColor: Colors.white,
                        color: ColorResources.primaryColor600,
                        onTap: (){
                         if(_formKey.currentState!.validate()){
                          widget.isSignUp == false ? viewModel.postOtp(context, viewModel.pinController.text):
                          viewModel.postSignUpOtp(context, viewModel.pinController.text);
                         }
                        },
                    );
                  },
                ),
                SizedBox(height: 52),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text(
                      '${getTranslated('otp_not_received', context)}',
                      style: TextStyles().getTitleStyle(),
                    ),
                    SizedBox(width: 4,),
                    Visibility(
                      visible: showResendText,
                      child: Center(
                        child: GestureDetector(
                          onTap: () {
                            Provider.of<AuthController>(context,listen: false).forgetPassword(context);
                            setState(() {
                              timerController.reset();
                              timerController.forward();
                              showResendText = false;
                            });
                          },
                          child:  Text(
                            '${getTranslated('resend_code', context)}',
                            style:TextStyles().getTitleStyle(fontSize: 16).copyWith(
                              color: ColorResources.primaryColor700
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Countdown extends AnimatedWidget {
  final Animation<int> animation;
  final VoidCallback onCountdownComplete; // لإطلاق حدث عند انتهاء المؤقت

  const Countdown({
    Key? key,
    required this.animation,
    required this.onCountdownComplete,
  }) : super(key: key, listenable: animation);

  @override
  Widget build(BuildContext context) {
    final clockTimer = Duration(seconds: animation.value);
    final timerText =
        '${clockTimer.inMinutes.remainder(60)}:${clockTimer.inSeconds.remainder(60).toString().padLeft(2, '0')}';

    if (animation.value == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onCountdownComplete());
    }

    return Text(
      timerText,
      style: TextStyles().getRegularStyle().copyWith(
          color: const Color(0xff146AA1)
      ),
    );
  }
}
