import 'package:arabian_peaks_app/features/passenger/widgets/passengers_itam.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/widgets/no_data_found_screen.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../controller/passenger_controller.dart';


class PassengerCard extends StatelessWidget {
  const PassengerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PassengerController>(
      builder: (context, viewModel, child) {
        final passengers = viewModel.passengerDetailsModel?.data ?? [];

        if (passengers.isEmpty) {
          return  Center(
            child: NoDataFoundScreen(
              text: '${getTranslated('no_passengers', context)}',
              desc: '${getTranslated('lorem_text', context)}',
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: passengers.length,
          itemBuilder: (context, index) {
            final passenger = passengers[index];
            return Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: 12
              ),
              child: PassengerItem(
                passenger: passenger,
                onDelete: () => _showDeleteSheet(context, passengerId: passenger.id),
              ),
            );
          },
        );
      },
    );
  }
  void _showDeleteSheet(BuildContext context,{
    required passengerId ,
  }) {

    showModalBottomSheet(
      backgroundColor: const Color(0xffFCFCFC),
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 250,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Center(
                child: Container(
                    height: 4,
                    width: 72,
                    decoration: BoxDecoration(
                        color: ColorResources.primaryColor2700,
                        borderRadius: BorderRadius.circular(8)
                    )
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 16
                ),
                child: Row(
                  children: [
                    Container(),
                    const Spacer(),
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                width: 1.5

                            )
                        ),
                        child: const Icon(Icons.close, color: Colors.black,),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('${getTranslated('remove_passenger', context)}', style: TextStyles().getSupTitleStyle(fontSize: 16)),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 20
                ),
                child: Text('${getTranslated('remove_passenger_confirmation', context)}', style: TextStyles().getSupTitleStyle().copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w300
                )),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: CustomButton(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        title: '${getTranslated('cancel', context)}',
                        color: ColorResources.primaryColor2700,
                      ),
                    ),
                    SizedBox(width: 12,),
                    Expanded(
                      child: Consumer<PassengerController>(builder: (BuildContext context, PassengerController value, Widget? child) {
                        return CustomButton(
                          onTap: (){
                            value.deletePassenger(context, id: passengerId);
                          },
                          title: '${getTranslated('yes_remove', context)}',
                          textColor: const Color(0xffEF676B),
                          color: Colors.white,
                          loadColor:const Color(0xffEF676B) ,
                          loading: value.removePassengersLoading,
                        ) ;
                      },),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

