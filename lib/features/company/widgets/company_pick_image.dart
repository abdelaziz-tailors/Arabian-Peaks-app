import 'dart:io';
import 'package:arabian_peaks_app/features/company/controller/company_controller.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';
import 'package:http/http.dart' as http;
class CompanyPickImage extends StatefulWidget {
  final String? image ;
  const CompanyPickImage({super.key, this.image});

  @override
  State<CompanyPickImage> createState() => _CompanyPickImageState();
}

class _CompanyPickImageState extends State<CompanyPickImage> {
  void _showPickerOptions(BuildContext context) {
    final viewModel = Provider.of<CompanyController>(context, listen: false);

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
              Text('${getTranslated('attach_image', context)}', style: TextStyles().getRegularStyle()),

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
  bool _isValidImageCompany = false;

  Future<void> _checkImageValidityCompany(String? url) async {
    if (url == null || url.isEmpty) return;
    try {
      final response = await http.head(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {
          _isValidImageCompany = true;
        });
      }
    } catch (e) {
      print("خطأ في تحميل الصورة: $e");
    }
  }


  @override
  void initState() {
    _checkImageValidityCompany(widget.image);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CompanyController>(context);

    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          widget.image != null ?    Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 0,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: CircleAvatar(
              maxRadius: 45,
              backgroundColor: Colors.white,
              backgroundImage: _isValidImageCompany
                  ? CachedNetworkImageProvider(widget.image ?? '')
                  : null, // لا تحمل الصورة إذا لم تكن صالحة
              child: !_isValidImageCompany
                  ? Padding(
                padding: const EdgeInsets.all(18.0),
                child: SvgPicture.asset('assets/svg/logo.svg'),
              )
                  : null, // استخدم الصورة الافتراضية إذا لم تكن الصورة صالحة
            ),
          ) : Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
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
                  : null,
              child: viewModel.imagePath == null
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
  }
}
