import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../shared/widgets/social_media_button.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppBar(
        showIcon: true,
        title: '${getTranslated('contact_us', context)}',
      ),
      body: Consumer<ProfileController>(
        builder: (context, value, child) {
          final formKey = GlobalKey<FormState>();

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              Center(child: SvgPicture.asset(Images.contactusimage)),
              SizedBox(height: 16),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('${getTranslated('full_name', context)}'),
                    _buildInputField(
                      icon: Images.smallusericon,
                      controller: value.fullNameController,
                      hintText: '${getTranslated('enter_full_name', context)}',
                      validator: (val) => val!.isEmpty ? '${getTranslated('full_name_is_required', context)}' : null,
                    ),
                    _buildLabel('${getTranslated('email', context)}'),
                    _buildInputField(
                      keyboardType: TextInputType.emailAddress,
                      icon: Images.smallmessageicon,
                      controller: value.emailController,
                      hintText: '${getTranslated('enter_email', context)}',
                      validator: (val) {
                        if (val!.isEmpty) return '${getTranslated('email_is_required', context)}';
                        return null;
                      },
                    ),
                    _buildLabel('${getTranslated('phone_number', context)}'),
                    _buildInputField(
                      icon: Images.smallphoneicon,
                      controller: value.phoneController,
                      hintText: '${getTranslated('enter_phone_number', context)}',
                      keyboardType: TextInputType.phone,
                      validator: (val) => val!.isEmpty ? '${getTranslated('phone_number_is_required', context)}' : null,
                    ),
                    _buildLabel('${getTranslated('message', context)}'),
                    CustomTextFormFiled(
                      borderColor: Colors.transparent,
                      hintText: '${getTranslated('enter_message', context)}',
                      controller: value.messageController,
                      maxLines: 4,
                      validator: (val) => val!.isEmpty ? '${getTranslated('message_is_required', context)}' : null,
                    ),
                    SizedBox(height: 16),
                    CustomButton(
                      loading: value.isLoading,
                      loadColor: Colors.white,
                      color: ColorResources.primaryColor600,
                      title: '${getTranslated('send', context)}',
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
