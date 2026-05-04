
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/helpers/utils/images.dart';

class SocialMediaButtons extends StatelessWidget {
  final double iconSize;
  final Color? iconColor;

  const SocialMediaButtons({super.key, this.iconSize = 40, this.iconColor});

  // فتح تطبيق التواصل الاجتماعي أو المتصفح إذا لم يكن التطبيق مثبتًا
  Future<void> _launchUrl(String appUrl, String webUrl) async {
    final Uri appUri = Uri.parse(appUrl);
    final Uri webUri = Uri.parse(webUrl);

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri);
    } else {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildIconButton(Images.facebookLogo, "fb://page/yourPageId", "https://www.facebook.com/yourPageId"),
        _buildIconButton(Images.twitterLogo, "twitter://profile/yourTwitterHandle", "https://twitter.com/yourTwitterHandle"),
        _buildIconButton(Images.tiktokLogo, "tiktok://profile/yourTikTokHandle", "https://www.tiktok.com/@yourTikTokHandle"),
        _buildIconButton(Images.instagramLogo, "instagram://profile/yourInstagramHandle", "https://www.instagram.com/yourInstagramHandle"),],
    );
  }

  Widget _buildIconButton(icon, String appUrl, String webUrl) {
    return GestureDetector(
      onTap: ()=> _launchUrl(appUrl, webUrl),
      child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SvgPicture.asset(
            fit: BoxFit.scaleDown,
            icon,
          )),
    );
  }
}
