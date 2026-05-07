import 'package:arabian_peaks_app/features/booking/domain/models/booking_reservation_details_model.dart';
import 'package:arabian_peaks_app/features/passenger/widgets/update_passenger.dart';
import 'package:arabian_peaks_app/core/shared/widgets/id_card/id_card_passenger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';

class PassengersItemReservations extends StatelessWidget {
  final Passengers passenger;
  final VoidCallback onDelete;
  final String reservationsId;

  const PassengersItemReservations({
    super.key,
    required this.passenger,
    required this.onDelete,
    required this.reservationsId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color:
                        passenger.status == 'pending'
                            ? ColorResources.pend
                            : passenger.status == 'accepted'
                            ? const Color(0xffF1F9FE)
                            : const Color(0xffFEF2F3),
                  ),
                  child: Row(
                    children: [
                      passenger.status == 'pending'
                          ? const SizedBox()
                          : passenger.status == 'accepted'
                          ? CircleAvatar(
                            radius: 12,
                            backgroundColor: ColorResources.primaryColor2700,
                            child: const Icon(
                              size: 18,
                              Icons.check,
                              color: Colors.white,
                            ),
                          )
                          : CircleAvatar(
                            radius: 12,
                            backgroundColor: const Color(0xffEF676B),
                            child: const Icon(
                              size: 18,
                              Icons.close,
                              color: Colors.white,
                            ),
                          ),
                      SizedBox(width: 4),
                      Text(
                        '${passenger.status}',
                        style: TextStyles().getTitleStyle(),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(),
              ],
            ),
            Row(
              children: [
                SizedBox(
                  height: 90,
                  width: 90,
                  child: IDCard(
                    imageUrlIdFront:
                        passenger.idCardFront ??
                        'https://blackbull.com/wp-content/uploads/2023/09/id-placeholder-fron.jpg',
                    imageUrlIdBack:
                        passenger.idCardBack ??
                        'https://blackbull.com/wp-content/uploads/2023/09/id-placeholder-fron.jpg',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        passenger.fullName ?? '',
                        style: TextStyles()
                            .getSupTitleStyle(fontSize: 13)
                            .copyWith(color: ColorResources.primaryColor2700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        passenger.email ?? '',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        passenger.phone ?? '',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        '${passenger.nationalId}',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        '${passenger.nationalIdExpireDate}',
                        style: TextStyles().getSupDescriptionStyle(
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12),
                Column(
                  children: [
                    GestureDetector(
                      child: SvgPicture.asset(
                        Images.smallediticon,
                        height: 22,
                        width: 22,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => UpdatePassenger(
                                  passengerId: '${passenger.id}',
                                  name: '${passenger.fullName}',
                                  email: '${passenger.email}',
                                  phone: '${passenger.phone}',
                                  idNumber: '${passenger.nationalId}',
                                  exDate: '${passenger.nationalIdExpireDate}',
                                  idFront: '${passenger.idCardFront}',
                                  idBack: '${passenger.idCardBack}',
                                  reservationsId: reservationsId,
                                ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: onDelete,
                      child: SvgPicture.asset(
                        Images.binicon,
                        height: 22,
                        width: 22,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
