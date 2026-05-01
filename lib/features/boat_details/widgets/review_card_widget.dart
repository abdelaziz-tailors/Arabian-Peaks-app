import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/helpers/utils/custom_themes.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.username,
    required this.time,
    required this.desc,
    required this.image,
  });
  final String? image;
  final String username;
  final String time;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            image != null && image != ''
                ? CircleAvatar(
                  radius: 20,
                  backgroundImage: CachedNetworkImageProvider(image!),
                )
                : const CircleAvatar(
                  backgroundColor: Colors.white30,
                  radius: 20,
                  child: FaIcon(FontAwesomeIcons.user, color: Colors.grey),
                ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(username, style: TextStyles().getSupTitleStyle()),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyles().getSupTitleStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    desc,
                    style: TextStyles().getSupTitleStyle().copyWith(
                      fontWeight: FontWeight.w300,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
