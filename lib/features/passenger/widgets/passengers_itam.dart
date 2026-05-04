import 'package:arabian_peaks_app/features/passenger/widgets/update_passenger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/shared/widgets/id_card/id_card_passenger.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';
import '../domain/models/passenger_details_model.dart';



class PassengerItem extends StatelessWidget {
  final Passenger passenger;
  final VoidCallback onDelete;

  const PassengerItem({super.key, required this.passenger, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: Colors.grey.shade300
          )
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            SizedBox(
              height: 90,
              width: 90,
              child: IDCard(imageUrlIdFront:
              passenger.idCardFront.toString(),
                  imageUrlIdBack: passenger.idCardBack.toString()),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(passenger.fullName ?? '',
                      style: TextStyles().getSupTitleStyle(fontSize: 13).copyWith(
                          color: ColorResources.primaryColor2700
                      )),
                  const SizedBox(height: 4),
                  Text(passenger.email ?? '',
                      style: TextStyles().getSupDescriptionStyle(fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(passenger.phone ?? '',
                    style: TextStyles().getSupDescriptionStyle(fontSize: 13),),
                  Text('${passenger.nationalId}',
                      style: TextStyles().getSupDescriptionStyle(fontSize: 13))
                  ,Text('${passenger.nationalIdExpireDate}',
                    style: TextStyles().getSupDescriptionStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12,),
            Column(
              children: [
                GestureDetector(
                  child: SvgPicture.asset(Images.smallediticon, height: 22, width: 22),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UpdatePassenger(
                      passengerId: '${passenger.id}',
                      name: '${passenger.fullName}',
                      email: '${passenger.email}',
                      phone: '${passenger.phone}',
                      idNumber: '${passenger.nationalId}',
                      exDate: '${passenger.nationalIdExpireDate}',
                      idFront: '${passenger.idCardFront}',
                      idBack: '${passenger.idCardBack}',
                    )),
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: onDelete,
                  child: SvgPicture.asset(Images.binicon, height: 22, width: 22),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}