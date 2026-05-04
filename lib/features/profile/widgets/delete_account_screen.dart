import 'package:arabian_peaks_app/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: "Delete Account"
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16
        ),
        child: ListView(
          children: [
            SizedBox(height: 16),
            Text(
              'You are about to delete your account once and for all',
              style: TextStyles().getTitleStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
                'You are about to start permanently deleting your account with the app, access to your account will be disabled and deleted once and for all.',
                style: TextStyles().getSupDescriptionStyle()),
            SizedBox(height: 16),
            Text(
                'When you delete your account, all your data will be permanently deleted, you will not be able to recover any of your data, and your account will cease to operate.',
                style: TextStyles().getSupDescriptionStyle()),
            SizedBox(height: 16),
            Text('What else should you know?',
                style:TextStyles().getTitleStyle(fontSize: 16)),
            SizedBox(height: 16),
            Text(
                "If you want to change your phone number, you don't need to delete your account, instead change your phone number from settings.",
                style: TextStyles().getSupDescriptionStyle()),
            SizedBox(height: 16),
            Text(
                "If you request to delete your account, your support tickets will be closed immediately such as complaints or inquiries you have filed, and you will not be able to see this information in the future.",
                style: TextStyles().getSupDescriptionStyle()),
            SizedBox(height: 16),
            Text(
                "Note: In some cases, we will not be able to delete your account, for example, when there is a problem with your account that has to do with trust, security, or fraud.",
                style: TextStyles().getSupDescriptionStyle()),
            SizedBox(height: 16),
            CustomButton(
              onTap: () {
                Provider.of<AuthController>(context, listen: false)
                    .deleteAccount(
                  context: context,
                 // استبدل بالقيمة الفعلية
                );
              },
              title: 'Start Deleting My Account',
              color: const Color(0xffEF676B),
            ),
            SizedBox(height: 16),

          ],
        ),
      ),
    );
  }
}
