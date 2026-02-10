import 'dart:io';
import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../localization/language_constrants.dart';
import '../../../utils/colors.dart';

class EmployeesPickImage extends StatelessWidget {
  final String? image ;
  const EmployeesPickImage({super.key, this.image});

  void _showPickerOptions(BuildContext context) {
    final viewModel = Provider.of<EmployeesController>(context, listen: false);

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
                            color: Colors.black,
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
               Text("${getTranslated('attach_image', context)}", style: TextStyles().getRegularStyle()),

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
                        '${getTranslated('gallery', context)}',
                        style: TextStyles().getRegularStyle(),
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
                        '${getTranslated('camera', context)}',
                        style: TextStyles().getRegularStyle(),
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
    final viewModel = Provider.of<EmployeesController>(context);
    return image == null ? Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ✅ عرض الصورة المختارة أو الصورة الافتراضية
          CircleAvatar(
            maxRadius: 50,
            backgroundColor: Colors.white,
            backgroundImage: viewModel.imagePath != null
                ? FileImage(File(viewModel.imagePath!)) as ImageProvider
                : null,
            child: viewModel.imagePath == null
                ? SvgPicture.asset(
              'assets/svg/person.svg',
              width: 50,
              height: 50,
            )
                : null,
          ),

          // ✅ زر اختيار الصورة
          Positioned.directional(
            textDirection: Directionality.of(context),
            bottom: -8,
            end: -10,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.1),
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () => _showPickerOptions(context),
                child: SvgPicture.asset('assets/svg/pick_image.svg'),
              ),
            ),
          ),
        ],
      ),
    ) :
   viewModel.imagePath != null ? Center(
     child: Stack(
       clipBehavior: Clip.none,
       children: [
         // ✅ عرض الصورة المختارة أو الصورة الافتراضية
         CircleAvatar(
           maxRadius: 50,
           backgroundColor: Colors.white,
           backgroundImage: viewModel.imagePath != null
               ? FileImage(File(viewModel.imagePath!)) as ImageProvider
               : null,
           child: viewModel.imagePath == null
               ? SvgPicture.asset(
             'assets/svg/person.svg',
             width: 50,
             height: 50,
           )
               : null,
         ),

         // ✅ زر اختيار الصورة
         Positioned.directional(
           textDirection: Directionality.of(context),
           bottom: -8,
           end: -10,
           child: Container(
             padding: EdgeInsets.all(10),
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(8),
               color: Colors.white,
               boxShadow: [
                 BoxShadow(
                   color: Colors.black.withValues(alpha:0.1),
                   blurRadius: 5,
                   spreadRadius: 1,
                 ),
               ],
             ),
             child: GestureDetector(
               onTap: () => _showPickerOptions(context),
               child: SvgPicture.asset('assets/svg/pick_image.svg'),
             ),
           ),
         ),
       ],
     ),
   ) :Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ✅ عرض الصورة المختارة أو الصورة الافتراضية
          CircleAvatar(
            maxRadius: 50,
            backgroundColor: Colors.white,
            backgroundImage:CachedNetworkImageProvider('$image'),
          ),

          // ✅ زر اختيار الصورة
          Positioned.directional(
            textDirection: Directionality.of(context),
            bottom: -8,
            end: -10,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.1),
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () => _showPickerOptions(context),
                child: SvgPicture.asset('assets/svg/pick_image.svg'),
              ),
            ),
          ),
        ],
      ),
    ) ;
  }
}
