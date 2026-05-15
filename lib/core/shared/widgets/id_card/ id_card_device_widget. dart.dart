import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/flutter_toast.dart';
import 'package:arabian_peaks_app/core/widgets/custom_network_image.dart';
import 'package:arabian_peaks_app/features/passenger/controller/passenger_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/features/passenger/widgets/custom_upload_id_back.dart';
import 'package:arabian_peaks_app/features/passenger/widgets/custom_upload_id_front.dart';
import 'package:arabian_peaks_app/features/view_image/presentation/screens/view_image_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Get;
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../component/appbars/custom_app_bar.dart';
import '../../component/button/custom_button.dart';

class IdCardWidget extends StatelessWidget {
  final String? idFront;
  final String? idBack;
  final String? idFrontNet;
  final String? idBackNet;
  final String? appBarTitle;
  const IdCardWidget({
    super.key,
    this.idFront,
    this.idBack,
    this.idFrontNet,
    this.idBackNet,
    this.appBarTitle,
  });

  @override
  Widget build(BuildContext context) {
    final passengersViewModel = Provider.of<PassengerController>(context);
    bool isImageSelected =
        passengersViewModel.idCardFront != null &&
        passengersViewModel.idCardBack != null;

    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: appBarTitle ?? context.strings.id_card,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xffe1eef8),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  InkWell(
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => ViewImageScreen(image: idFrontNet ?? ''),
                          ),
                        ),
                    child: CustomNetworkImage(
                      url:
                          idFrontNet ??
                          'https://static.vecteezy.com/system/resources/thumbnails/054/466/097/small/employee-identification-card-design-with-and-text-placeholder-vector.jpg',
                      fit: BoxFit.cover,
                      width: (context.width - 72) / 2,
                      height: 80,
                    ),
                  ),
                  InkWell(
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => ViewImageScreen(image: idBackNet ?? ''),
                          ),
                        ),
                    child: CustomNetworkImage(
                      url:
                          idBackNet ??
                          'https://static.vecteezy.com/system/resources/thumbnails/054/466/097/small/employee-identification-card-design-with-and-text-placeholder-vector.jpg',
                      fit: BoxFit.cover,
                      width: (context.width - 72) / 2,
                      height: 80,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            _buildText(
              context.strings.id_card,
              TextStyles().getSupTitleStyle(fontSize: 20),
              Colors.black,
            ),
            SizedBox(height: 20),
            _buildText(
              context.strings.document_photo_front_side,
              TextStyles()
                  .getSupTitleStyle(fontSize: 16)
                  .copyWith(fontWeight: FontWeight.w300),
              ColorResources.black950,
            ),
            SizedBox(height: 12),

            CustomUploadIdFront(
              buttonText:
                  passengersViewModel.idCardFront == null
                      ? context.strings.upload
                      : context.strings.reupload,
              idFront: idFront,
              idFrontNet: idFrontNet,
            ),
            SizedBox(height: 30),

            _buildText(
              context.strings.document_photo_back_side,
              TextStyles()
                  .getSupTitleStyle(fontSize: 16)
                  .copyWith(fontWeight: FontWeight.w300),
              ColorResources.black950,
            ),
            SizedBox(height: 12),
            CustomUploadIdBack(
              buttonText:
                  passengersViewModel.idCardBack == null
                      ? context.strings.upload
                      : context.strings.reupload,
              idBack: idBack,
              idBackNet: idBackNet,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 35),
              child: CustomButton(
                onTap: () {
                  isImageSelected
                      ? Get.navigator?.pop()
                      : FlutterToast.showToast(
                        context.strings.please_upload_both_images,
                        type: ToastType.warning,
                      );
                },
                title: context.strings.send,
                color:
                    isImageSelected
                        ? ColorResources.primaryColor600
                        : Colors.grey,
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
