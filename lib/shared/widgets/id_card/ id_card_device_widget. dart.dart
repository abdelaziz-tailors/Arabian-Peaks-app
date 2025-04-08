import 'package:arabian_peaks_app/features/passenger/controller/passenger_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../features/passenger/widgets/custom_upload_id_back.dart';
import '../../../features/passenger/widgets/custom_upload_id_front.dart';
import '../../../localization/language_constrants.dart';
import '../../../main.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/flutter_toast.dart';
import '../../component/appbars/ custom_app_bar.dart';
import '../../component/button/custom_button.dart';

class IdCardWidget extends StatelessWidget {
  final String? idFront ;
  final String? idBack ;
  final String? idFrontNet ;
  final String? idBackNet ;
  final String? appBarTitle ;
  const IdCardWidget({super.key, this.idFront, this.idBack, this.idFrontNet, this.idBackNet, this.appBarTitle});

  @override
  Widget build(BuildContext context) {
    final passengersViewModel = Provider.of<PassengerController>(context);
    bool isImageSelected =
        passengersViewModel.idCardFront != null &&
            passengersViewModel.idCardBack != null;

    return Scaffold(
      appBar:  CustomAppBar(
        showIcon: true,
        title: appBarTitle??'${getTranslated('id_card', context)}',
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            SvgPicture.asset(Images.idImage),
            SizedBox(height: 20),
            _buildText('${getTranslated('id_card', context)}',
                TextStyles().getSupTitleStyle(fontSize: 20), Colors.black),
            SizedBox(height: 20),
            _buildText(
                '${getTranslated('document_photo_front_side', context)}',
                TextStyles()
                    .getSupTitleStyle(fontSize: 16)
                    .copyWith(fontWeight: FontWeight.w300),
                ColorResources.black950),
            SizedBox(height: 12),

            CustomUploadIdFront(
              buttonText: passengersViewModel.idCardFront ==
                  null
                  ? "${getTranslated('upload', context)}"
                  : "${getTranslated('reupload', context)}",
              idFront: idFront,
              idFrontNet: idFrontNet,
            ),
            SizedBox(height: 30),

            _buildText(
                "${getTranslated('document_photo_back_side', context)}",
                TextStyles()
                    .getSupTitleStyle(fontSize: 16)
                    .copyWith(fontWeight: FontWeight.w300),
                ColorResources.black950),
            SizedBox(height: 12),
            CustomUploadIdBack(
              buttonText: passengersViewModel.idCardBack ==
                  null
                  ? "${getTranslated('upload', context)}"
                  : "${getTranslated('reupload', context)}",
              idBack: idBack,
              idBackNet: idBackNet,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 35),
              child: CustomButton(
                onTap: () {
                  isImageSelected ? Get.navigator?.pop() : FlutterToast.showToast('${getTranslated('please_upload_both_images', context)}',type: ToastType.warning);
                },
                title: '${getTranslated('send', context)}',
                color:
                isImageSelected ? ColorResources.primaryColor600 : Colors.grey,
                textColor: ColorResources.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildText(String text, TextStyle style, Color color) {
    return Text(text, style: style.copyWith(color: color));
  }
}
