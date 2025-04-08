import 'dart:developer';
import 'dart:io';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfilePickImage extends StatelessWidget {
  final String? image ;
  const ProfilePickImage({super.key, this.image});

  void _showPickerOptions(BuildContext context) {
    final viewModel = Provider.of<ProfileController>(context, listen: false);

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
              Text("Attach Image", style: TextStyles().getRegularStyle()),

              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      GestureDetector(
                        onTap: (){
                          viewModel.pickImage(ImageSource.gallery);
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: ColorResources.white
                          ),
                          child: SvgPicture.asset('assets/svg/GallaryIcon.svg'),
                        ),
                      ),
                      SizedBox(height: 8,),
                      Text(
                        'Gallery',
                        style:TextStyles().getSupDescriptionStyle(),
                      )
                    ],
                  ),
                  SizedBox(width: 12,),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: (){
                          viewModel.pickImage(ImageSource.camera);
                          Navigator.of(context).pop();

                        },
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: ColorResources.white
                          ),
                          child: SvgPicture.asset('assets/svg/CameraIcon.svg'),
                        ),
                      ),
                      SizedBox(height: 8,),
                      Text(
                        'Camera',
                        style: TextStyles().getSupDescriptionStyle(),
                      )
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (context, viewModel, child) {
        log('إعادة بناء الواجهة: ${viewModel.imagePath}');

        return Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: CircleAvatar(
                  maxRadius: 50,
                  backgroundColor: Colors.white,
                  backgroundImage: viewModel.imagePath != null
                      ? FileImage(File(viewModel.imagePath!)) as ImageProvider
                      : image != null
                      ? CachedNetworkImageProvider(image!)
                      : null,
                  child: viewModel.imagePath == null || image == null
                      ? SvgPicture.asset(
                    'assets/svg/person.svg',
                    width: 50,
                    height: 50,
                  )
                      : null,
                ),
              ),
              Positioned.directional(
                textDirection: Directionality.of(context),
                bottom: -8,
                end: -10,
                child: GestureDetector(
                  onTap: () => _showPickerOptions(context),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: SvgPicture.asset('assets/svg/pick_image.svg'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
