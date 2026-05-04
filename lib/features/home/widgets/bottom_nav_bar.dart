import 'package:arabian_peaks_app/features/home/controller/home_controller.dart';
import 'package:arabian_peaks_app/features/profile/controller/profile_controller.dart';
import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/dialog/log_out_confirmation_dialog_widget.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';
import '../../search/screens/search_screen.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
      (context.strings.home),
      (context.strings.booking),
      (context.strings.wishlist),
      (context.strings.profile),
    ];
    return Consumer<HomeController>(
      builder: (context, navigationProvider, child) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            if (didPop) {
              return;
            }

            final bool shouldLogOut =
                await showCupertinoModalPopup<bool>(
                  context: context,
                  builder: (_) => const LogOutConfirmationDialogWidget(),
                ) ??
                false;

            if (shouldLogOut && context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: navigationProvider.currentIndex,
              children: navigationProvider.screens,
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              backgroundColor: ColorResources.primaryColor2700,
              shape: const CircleBorder(),
              child: SvgPicture.asset(Images.searchnav),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: AnimatedBottomNavigationBar.builder(
              height: 60,
              itemCount: navigationProvider.iconList.length,
              tabBuilder: (int index, bool isActive) {
                final color =
                    isActive ? ColorResources.primaryColor2700 : Colors.black;

                return GestureDetector(
                  onTap: () {
                    navigationProvider.setCurrentIndex(index);
                    index == 3
                        ? Provider.of<ProfileController>(
                          context,
                          listen: false,
                        ).changeSwitched()
                        : '';
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color:
                              isActive
                                  ? const Color(0xffC5DAF2)
                                  : Colors.transparent,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 3.0,
                            horizontal: 12,
                          ),
                          child: SvgPicture.asset(
                            isActive
                                ? navigationProvider.iconListActive[index]
                                : navigationProvider.iconList[index],
                            height: 24,
                            width: 24,
                          ),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        labels[index],
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles().getSupDescriptionStyle().copyWith(
                          color: color,
                          fontSize: prefs?.getString('lang') == 'en' ? 14 : 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                );
              },
              activeIndex: navigationProvider.currentIndex,
              gapLocation: GapLocation.center,
              notchSmoothness: NotchSmoothness.defaultEdge,
              onTap: navigationProvider.setCurrentIndex,
              backgroundColor: Colors.white,
            ),
          ),
        );
      },
    );
  }
}
