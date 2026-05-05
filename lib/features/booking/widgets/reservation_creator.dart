import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/widgets/custom_network_image.dart';
import 'package:arabian_peaks_app/features/booking/domain/models/booking_reservation_details_model.dart';
import 'package:flutter/material.dart';

class ReservationCreator extends StatelessWidget {
  const ReservationCreator({super.key, required this.creator});
  final Creator? creator;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorResources.primaryColor),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: ColorResources.green,
              ),
              child: Text(
                context.strings.reservation_creator,
                style: TextStyles().getTitleStyle(),
              ),
            ),
            Row(
              children: [
                CustomNetworkImage(
                  url: creator?.image ?? '',
                  fit: BoxFit.cover,
                  width: 80,
                  height: 80,
                  errorImage:
                      'https://upload.wikimedia.org/wikipedia/commons/8/89/Portrait_Placeholder.png',
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        creator?.name ?? '',
                        style: TextStyles()
                            .getSupTitleStyle(fontSize: 13)
                            .copyWith(color: ColorResources.primaryColor2700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        creator?.email ?? '',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        creator?.phone ?? '',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
