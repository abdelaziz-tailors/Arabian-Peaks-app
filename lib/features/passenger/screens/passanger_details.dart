import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/word_pluralize.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/dialog/congratulations_dialog.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../home/widgets/bottom_nav_bar.dart';
import '../controller/passenger_controller.dart';
import '../widgets/passenger_card.dart';
import 'add_passengers_screen.dart';

class PassengersDetails extends StatefulWidget {
  const PassengersDetails({super.key, required this.passengersCount});
  final int passengersCount;

  @override
  State<PassengersDetails> createState() => _PassengersDetailsState();
}

class _PassengersDetailsState extends State<PassengersDetails> {
  @override
  void initState() {
    Provider.of<PassengerController>(
      context,
      listen: false,
    ).getPassenger(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onBackPress: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const BottomNavBar()),
            (route) => false,
          );
        },
        title: context.strings.passengers_details,
        showIcon: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Skeletonizer(
                enabled: context.watch<PassengerController>().isLoading,
                child: const PassengerCard(),
              ),
              SizedBox(height: 12),
              Column(
                children: [
                  Center(
                    child: GestureDetector(
                      onTap:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => AddPassengerScreen(
                                    newPassenger: true,
                                    passengersCount: widget.passengersCount,
                                  ),
                            ),
                          ),
                      child: DottedBorder(
                        borderType: BorderType.RRect,
                        radius: Radius.circular(16),
                        dashPattern: const [6, 3],
                        color: Colors.blue,
                        strokeWidth: 1.5,
                        child: Container(
                          height: MediaQuery.of(context).size.height * 0.06,
                          width: MediaQuery.of(context).size.width * 0.9,
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            spacing: 8,
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.add, color: Colors.blue),
                              Text(
                                context.strings.add_new_passenger,
                                style: TextStyles().getTitleStyle().copyWith(
                                  color: ColorResources.primaryColor2700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Consumer<PassengerController>(
                    builder: (context, viewModel, child) {
                      final passengers =
                          viewModel.passengerDetailsModel?.data ?? [];
                      return passengers.length < widget.passengersCount
                          ? Text(
                            '${context.isArabic ? 'متبقي ' : ''
                                    ''}${WordPluralize.pluralizeWord(context, arabicSingular: ''
                            'مسافر', arabicDual: 'مسافران', arabicPlural: ''
                            'مسافرين', isFemaleWord: false, englishWord: ''
                            'Passenger'
                            '', count: widget.passengersCount - passengers.length)}${context.isArabic ? ''
                                    '' : ' Remaining'}',
                            style: TextStyle(color: Colors.red, fontSize: 18),
                          )
                          : CustomButton(
                            title: context.strings.submit,
                            textColor: Colors.white,
                            color: ColorResources.primaryColor2700,
                            onTap: () {
                              showDialog(
                                context: context,
                                builder:
                                    (context) => CongratulationsDialog(
                                      title: context.strings.thank_you,
                                      message:
                                          context
                                              .strings
                                              .thanks_for_reserving_message,
                                      buttonText: context.strings.go_to_home,
                                      iconButtonColor: 'assets/svg/home-3.svg',
                                      buttonColor: Colors.white,
                                      textButtonColor:
                                          ColorResources.primaryColor2700,
                                      onTap: () {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) =>
                                                    const BottomNavBar(),
                                          ),
                                          (route) => false,
                                        );
                                      },
                                    ),
                              );
                            },
                          );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
