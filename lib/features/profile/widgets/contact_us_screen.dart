import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/custom_text.dart';
import '../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../core/shared/widgets/id_phone_validation_screen.dart';
import '../../../core/shared/widgets/social_media_button.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppBar(
        showIcon: true,
        title: context.strings.contact_us,
      ),
      body: Consumer<ProfileController>(
        builder: (context, value, child) {
          final formKey = GlobalKey<FormState>();

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              Center(child: SvgPicture.asset(Images.contactUsImage)),
              SizedBox(height: 16),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel(context.strings.full_name),
                    _buildInputField(
                      icon: Images.smallusericon,
                      controller: value.fullNameController,
                      hintText: context.strings.enter_full_name,
                      validator: (val) => val!.isEmpty ? context.strings.full_name_is_required : null,
                    ),
                    _buildLabel(context.strings.email),
                    _buildInputField(
                      keyboardType: TextInputType.emailAddress,
                      icon: Images.smallmessageicon,
                      controller: value.emailController,
                      hintText: context.strings.enter_email,
                      validator: (val) {
                        if (val!.isEmpty) return context.strings.email_is_required;
                        return null;
                      },
                    ),

                    IDPhoneValidationScreen(controller: value.phoneController,),

                    _buildLabel(context.strings.message),
                    CustomTextFormFiled(
                      borderColor: Colors.transparent,
                      hintText: context.strings.enter_message,
                      controller: value.messageController,
                      maxLines: 4,
                      validator: (val) => val!.isEmpty ? context.strings.message_is_required : null,
                    ),
                    SizedBox(height: 16),
                    CustomButton(
                      loading: value.isLoading,
                      loadColor: Colors.white,
                      color: ColorResources.primaryColor600,
                      title: context.strings.send,
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          value.contactUsSendMessage(context);
                        }
                      },
                    ),
                    SizedBox(height: 16),
                    const SocialMediaButtons(),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 12, bottom: 8),
      child: CustomText(text),
    );
  }

  Widget _buildInputField({
    required String icon,
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Row(
      children: [
        CustomTextFiledIcon(image: icon),
        SizedBox(width: 8),
        Expanded(
          child: CustomTextFormFiled(
            borderColor: Colors.transparent,
            hintText: hintText,
            controller: controller,
            textInputType: keyboardType,
            validator: validator,
          ),
        ),
      ],
    );
  }

}

class CustomTextFiledIcon extends StatelessWidget {
  const CustomTextFiledIcon({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: ColorResources.white),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SvgPicture.asset(image),
    );
  }
}
