import 'package:arabian_peaks_app/core/widgets/custom_image.dart';
import 'package:arabian_peaks_app/localization/language_constrants.dart';
import 'package:arabian_peaks_app/shared/component/button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key, required this.storeUrl});
  final String storeUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomImage(imagePath: 'assets/images/force_update.png'),
            const Gap(40),
            Text(
              getTranslated('please_update', context)!,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const Gap(16),
            CustomButton(
              onTap: () async {
                final url = Uri.parse(storeUrl);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تعذر فتح رابط التحديث.')),
                    );
                  }
                }
              },
              title: getTranslated('update_now', context)!,
            ),
          ],
        ),
      ),
    );
  }
}
