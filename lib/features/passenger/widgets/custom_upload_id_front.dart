import 'dart:io';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/images.dart';
import '../controller/passenger_controller.dart';

class CustomUploadIdFront extends StatefulWidget {
  final String? buttonText;
  final String? idFront;
  final String? idFrontNet;
  const CustomUploadIdFront({
    super.key,
    this.buttonText,
    this.idFront,
    this.idFrontNet,
  });

  @override
  State<CustomUploadIdFront> createState() => _CustomUploadIdFrontState();
}

class _CustomUploadIdFrontState extends State<CustomUploadIdFront> {
  String? _idFrontNet;
  @override
  void initState() {
    super.initState();
    _idFrontNet = widget.idFrontNet;
  }

  Future<void> _pickGalleryImageFront(context) async {
    final passengerController = Provider.of<PassengerController>(
      context,
      listen: false,
    );
    Navigator.of(context).pop();

    final ImagePicker picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        passengerController.setFrontIdImage(pickedImage.path);
        _idFrontNet = null; // التأكد من عدم عرض الصورة القديمة من الشبكة
      });
    }
  }

  Future<void> _pickFrontCameraImage(context) async {
    final passengerController = Provider.of<PassengerController>(
      context,
      listen: false,
    );
    Navigator.of(context).pop();

    final ImagePicker picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (pickedImage != null) {
      setState(() {
        passengerController.setFrontIdImage(pickedImage.path);
        _idFrontNet = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: SizedBox(
            height: 190,
            width: 300,
            child: Center(
              child: DottedBorder(
                dashPattern: const [10, 10],
                color: ColorResources.primaryColor600.withValues(alpha: 0.5),
                child: Container(
                  height: 116,
                  width: 232,
                  decoration: BoxDecoration(
                    color: ColorResources.primaryColor2700.withValues(
                      alpha: 0.07,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Consumer<PassengerController>(
                    builder: (context, passengerController, child) {
                      String? imagePath = passengerController.idCardFront;

                      if (imagePath != null && File(imagePath).existsSync()) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: FileImage(
                                File(imagePath),
                              ), // تحميل الصورة المحلية
                            ),
                          ),
                        );
                      } else if (_idFrontNet != null &&
                          _idFrontNet!.isNotEmpty) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: CachedNetworkImageProvider(
                                _idFrontNet!,
                              ), // تحميل الصورة من الإنترنت
                            ),
                          ),
                        );
                      } else {
                        return const SizedBox(); // لا يوجد صورة
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 140,
          right: 110,
          bottom: 20,
          child: Container(
            decoration: BoxDecoration(
              color: ColorResources.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            width: 136,
            height: 44,
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: const Color(0xffFCFCFC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                  ),
                  builder: (context) {
                    return DraggableScrollableSheet(
                      expand: false,
                      initialChildSize: 0.3, // نصف الشاشة
                      maxChildSize: 0.5, // أقصى ارتفاع للشاشة
                      minChildSize: 0.3, // أقل ارتفاع
                      builder:
                          (_, controller) =>
                              _buildFilterUI(controller, context),
                    );
                  },
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  SvgPicture.asset(Images.uploadICon),
                  Text(
                    '${widget.buttonText}',
                    style: TextStyles().getTitleStyle().copyWith(
                      color: ColorResources.primaryColor2700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterUI(ScrollController controller, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 72,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: ColorResources.primaryColor2700,
              ),
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Container(),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  SystemNavigator.pop();
                }, // Keeps it always enabled
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ColorResources.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SvgPicture.asset('assets/svg/CloseIcon.svg'),
                ),
              ),
            ],
          ),
          Center(
            child: Text(
              context.strings.attach_image,
              style: TextStyles().getTitleStyle().copyWith(fontSize: 18),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () => _pickGalleryImageFront(context),
                      child: Container(
                        height: 64,
                        width: 64,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SvgPicture.asset(Images.gallery),
                      ),
                    ),
                    Text(
                      context.strings.gallery,
                      style: TextStyles().getSupDescriptionStyle(fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(width: 40),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () => _pickFrontCameraImage(context),
                      child: Container(
                        height: 64,
                        width: 64,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SvgPicture.asset(Images.camera),
                      ),
                    ),
                    Text(
                      context.strings.camera,
                      style: TextStyles().getSupDescriptionStyle(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
