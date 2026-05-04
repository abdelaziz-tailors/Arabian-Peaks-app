import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../../core/helpers/utils/dimensions.dart';
import '../button/custom_button.dart';

class LogOutConfirmationDialogWidget extends StatelessWidget {
  final bool isDelete;
  const LogOutConfirmationDialogWidget({super.key, this.isDelete = false});
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 52,
                    height: 52,
                    child: SvgPicture.asset(Images.logOutIcon),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      isDelete
                          ? Dimensions.paddingSizeDefault
                          : Dimensions.paddingSizeLarge,
                      13,
                      isDelete
                          ? Dimensions.paddingSizeDefault
                          : Dimensions.paddingSizeLarge,
                      0,
                    ),
                    child: Text(
                      context.strings.exit_app_prompt,
                      style: TextStyles().getSupDescriptionStyle().copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        Dimensions.paddingSizeDefault,
                        24,
                        Dimensions.paddingSizeDefault,
                        Dimensions.paddingSizeDefault,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomButton(
                                buttonRadius: 8,
                                title: context.strings.yes,
                                color: Theme.of(context).colorScheme.error,
                                textColor: Colors.white,
                                onTap: () {
                                  SystemNavigator.pop();
                                },
                              ),
                            ),
                            const SizedBox(width: Dimensions.paddingSizeSmall),
                            Expanded(
                              child: CustomButton(
                                buttonRadius: 8,
                                title: context.strings.no,
                                textColor: Colors.white,
                                color: Theme.of(
                                  context,
                                ).hintColor.withValues(alpha: .25),
                                onTap: () => Navigator.pop(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      Dimensions.paddingSizeDefault,
                    ),
                    child: SizedBox(
                      width: 18,
                      child: SvgPicture.asset(
                        Images.cross,
                        colorFilter: ColorFilter.mode(
                          const Color(0xFF4B566B),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
