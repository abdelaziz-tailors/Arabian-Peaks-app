import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/dialog/congratulations_dialog.dart';
import '../../../utils/colors.dart';
import '../../home/widgets/bottom_nav_bar.dart';
import '../controller/passenger_controller.dart';
import '../widgets/passenger_card.dart';
import 'add_passengers_screen.dart';

class PassengersDetails extends StatefulWidget {
  const PassengersDetails({super.key});

  @override
  State<PassengersDetails> createState() => _PassengersDetailsState();
}

class _PassengersDetailsState extends State<PassengersDetails> {
  @override
  void initState() {
    Provider.of<PassengerController>(context, listen: false)
        .getPassenger(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppBar(
        onBackPress: (){
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const BottomNavBar()), (route) => false , );

        },
        title: '${getTranslated('passengers_details', context)}',
        showIcon: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Skeletonizer(
                  enabled: context.watch<PassengerController>().isLoading,
                  child: const PassengerCard()),
              SizedBox(
                height: 12,
              ),
              Column(
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        // Action on button tap
                      },
                      child: GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPassengerScreen())),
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
                                vertical: 12, horizontal: 16),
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
                                Text('${getTranslated('add_new_passenger', context)}',
                                    style: TextStyles().getTitleStyle().copyWith(
                                        color: ColorResources.primaryColor2700)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  CustomButton(
                    title: '${getTranslated('submit', context)}',
                    textColor: Colors.white,
                    color: ColorResources.primaryColor2700,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => CongratulationsDialog(
                          title:'${getTranslated('thank_you', context)}',
                          message:
                          '${getTranslated('lorem_text', context)}',
                          buttonText:'${getTranslated('go_to_home', context)}',
                          iconButtonColor: 'assets/svg_icon/home-3.svg',
                          buttonColor: Colors.white,
                          textButtonColor: ColorResources.primaryColor2700,
                          onTap: () {
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const BottomNavBar()), (route) => false , );
                          },
                        ),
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
