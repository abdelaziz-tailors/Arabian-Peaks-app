import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';

import '../../../core/shared/widgets/arrow_back_widget.dart';

class CustomProfileOption extends StatelessWidget {
  const CustomProfileOption(
      {super.key,
      required this.title,
      this.ontap,
      required this.image,
      this.showicon,
      this.showimgae});
  final String title;
  final String image;

  final bool? showicon;
  final bool? showimgae;

  final void Function()? ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 48,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 14),
              child: Row(
                spacing: 20,
                children: [
                  showimgae ?? true ? SvgPicture.asset(image) : Container(),
                  Text(
                    title,
                    style: TextStyles().getSupTitleStyle().copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
            showicon ?? true
                ?  Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: 10
                  ),
                  child: ArrowBackWidget(
                              width: 24,
                  height: 24,
                  icon: 'assets/svg/arrow_right.svg'
                            ),
                )
                : Container(),
          ],
        ),
      ),
    );
  }
}
