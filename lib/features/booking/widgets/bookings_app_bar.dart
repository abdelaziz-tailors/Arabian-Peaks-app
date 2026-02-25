import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/localization/language_constrants.dart';
import 'package:arabian_peaks_app/shared/component/appbars/custom_app_bar.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BookingsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BookingsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (_, profileController, _) {
        final bool isHead =
            profileController.myProfileModel?.data?.roleAtDepartment == "head";
        return isHead
            ? Consumer<BookingController>(
              builder: (_, controller, _) {
                return AppBar(
                  backgroundColor: ColorResources.white,
                  title: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 24,
                          spreadRadius: 0,
                          offset: Offset(0, 4),
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 22),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.setMainTab(0),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${getTranslated('personal', context)}',

                                    style: TextStyles()
                                        .getSupTitleStyle()
                                        .copyWith(
                                          color:
                                              controller.currentMainTab == 0
                                                  ? ColorResources.primaryColor
                                                  : Colors.black,
                                        ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    width:
                                        controller.currentMainTab == 1
                                            ? 0
                                            : 152,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: ColorResources.primaryColor600,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.setMainTab(1),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${getTranslated('company', context)}',
                                    style: TextStyles()
                                        .getSupTitleStyle()
                                        .copyWith(
                                          color:
                                              controller.currentMainTab == 0
                                                  ? Colors.black
                                                  : ColorResources
                                                      .primaryColor600,
                                        ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    width:
                                        controller.currentMainTab == 0
                                            ? 0
                                            : 152,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: ColorResources.primaryColor600,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
            : CustomAppBar(title: '${getTranslated('booking', context)}');
      },
    );
  }
}
