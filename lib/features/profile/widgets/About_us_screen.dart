import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/widgets/social_media_button.dart';
import '../../../utils/custom_themes.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  void initState() {
    final profileViewModel =
        Provider.of<ProfileController>(context, listen: false);
    profileViewModel.aboutUs(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final load = context.watch<ProfileController>().isLoading;
    return Scaffold(
      appBar:  CustomAppBar(
        showIcon: true,
        title: "${getTranslated('about_us', context)}",
      ),
      body: Consumer<ProfileController>(builder: (context, viewModel, child) {
        return ListView(
            physics: const BouncingScrollPhysics(),
            children: [
          Center(child: SvgPicture.asset(Images.aboutUsImage)),
         load ? _buildTextShimmerEffect() : Padding(
           padding:EdgeInsets.symmetric(
               horizontal: 16
           ),
           child: Text(
               style:
                   TextStyles().getSupDescriptionStyle(),
               viewModel.aboutUsModel?.data.description ?? ''),
         ),
         SizedBox(height: 16,),
              const SocialMediaButtons(),
              SizedBox(height: 16,),
            ]);
      }),
    );
  }
  Widget _buildTextShimmerEffect() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor:  Colors.grey[100]!,
          child: Text(
            'Lorem ipsum dolor sit amet consectetur. Egestas congue tellus eu urna varius turpis hac. Ligulavilirra mauris nunc cras.',
            style: TextStyles().getSupDescriptionStyle(),
          )
      ),
    ) ;
  }
}

