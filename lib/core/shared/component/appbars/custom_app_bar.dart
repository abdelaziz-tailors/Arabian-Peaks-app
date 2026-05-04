import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/shared/widgets/arrow_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color? titleColor;
  final bool isBackButtonExist;
  final VoidCallback? onBackPress;
  // final IconData? icon;
  final bool showIcon;
  final Widget? titleWidget;
  final Widget? leading;
  final double? height;
  final Color? color;
  final Color? topColor;
  final Brightness? topColorIcon;

  final List<Widget>? actions;
  final Widget? logo;
  final bool isCenterTitle;
  final Widget? bottomWidget;
  final double? bottomSize;
  final double? titleSize;
  final Color? bottomColor;
  final Widget? centerLogo;
  final IconData? iconBack;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.centerLogo,
    this.titleColor,
    this.isBackButtonExist = true,
    this.isCenterTitle = false,
    this.showIcon = false,
    // this.icon,
    this.bottomWidget,
    this.bottomSize,
    this.leading,
    this.bottomColor,
    this.height,
    this.logo,
    this.color,
    this.actions,
    this.onBackPress,
    this.iconBack,
    this.titleSize,
    this.topColor,
    this.topColorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(((height ?? 60) - (bottomSize ?? 0))),
      child: AppBar(
        scrolledUnderElevation: 0,
        shadowColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: topColor ?? Colors.white,
          statusBarIconBrightness: topColorIcon ?? Brightness.dark,
        ),
        backgroundColor: Colors.transparent,
        centerTitle: isCenterTitle,
        leading:
            leading ??
            (isBackButtonExist
                ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Visibility(
                        visible: showIcon,
                        child: GestureDetector(
                          onTap: onBackPress ?? () => Navigator.pop(context),
                          child: Container(
                            width: 45,
                            height: 45,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 24,
                                  spreadRadius: 0,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ArrowBackWidget(
                              icon: 'assets/svg/arrow left.svg',
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      titleWidget ??
                          (title != null
                              ? Text(
                                title ?? '',
                                style: TextStyles().getTitleStyle(fontSize: 16),
                              )
                              : centerLogo ?? const SizedBox.shrink()),
                      const Spacer(),
                      Visibility(
                        visible: showIcon,
                        child:
                            logo ??
                            SvgPicture.asset(
                              height: 24,
                              width: 24,
                              'assets/svg/logo.svg',
                            ),
                      ),
                    ],
                  ),
                )
                : const SizedBox()),
        elevation: 0.0,
        leadingWidth: double.infinity,
        bottomOpacity: 0.0,
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.maxFinite, height ?? 60);
}
