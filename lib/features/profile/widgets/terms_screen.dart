import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../utils/custom_themes.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  @override
  void initState() {
    Provider.of<ProfileController>(context, listen: false).termsAndConditions(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final load = context.watch<ProfileController>().isLoading;
    return Scaffold(
        appBar:  CustomAppBar(
          showIcon: true,
          title: '${getTranslated('terms_conditions', context)}',
        ),
        body: Consumer<ProfileController>(builder: (context, viewModel, child) {
          return ListView(
            physics: const BouncingScrollPhysics(),
              children: [
            SvgPicture.asset(Images.termsandconditionsimage),
                SizedBox(height: 16,),
                load ? _buildTextShimmerEffect() : Padding(
                  padding:EdgeInsets.symmetric(
                      horizontal: 16
                  ),
                  child: Text(
                      style:
                      TextStyles().getSupDescriptionStyle(),
                      viewModel.termsAndConditionsModel?.data.description ?? ''),
                ),
                SizedBox(height: 16,),
              ]);
        }));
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

