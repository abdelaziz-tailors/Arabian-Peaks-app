
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../../core/helpers/utils/custom_themes.dart';
import '../animation/ tap_effect. dart.dart';
import '../loading_spinner. dart.dart';
import '../svg_icon.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback _onTap;
  final Widget? _child;
  final String? _title;
  final Color? _color;
  final Color? _borderColor;
  final Color? _textColor;
  final double? _width;
  final double? _height;
  final double? _buttonRadius;
  final double? _fontSize;
  final String? _icon;
  final Color? _iconColor;
  final bool _isRounded;
  final bool _isOutlined;
  final bool _widerPadding;
  final bool _loading;
  final bool _mainAxis;
  final Color? _loadColor;

  const CustomButton({
    super.key,
    required VoidCallback onTap,
    Widget? child,
    String? title,
    String? icon,
    Color? iconColor,
    Color? color,
    Color? loadColor,
    Color? textColor,
    Color? borderColor,
    double? width,
    double? fontSize,
    double? height,
    //double? bottonRadius,
    bool isRounded = true,
    bool isOutlined = false,
    bool widerPadding = false,
    bool loading = false,
    bool mainAxis = true,
    double? buttonRadius,
  })  : _onTap = onTap,
        _child = child,
        _title = title,
        _icon = icon,
        _iconColor = iconColor,
        _color = color,
        _textColor = textColor,
        _width = width,
        _fontSize = fontSize,
        _height = height,
        _isRounded = isRounded,
        _isOutlined = isOutlined,
        _widerPadding = widerPadding,
        _loading = loading,
        _mainAxis = mainAxis,
        _loadColor = loadColor,
        _buttonRadius = buttonRadius,
        _borderColor = borderColor;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(),
      child: SizedBox(
        width: _width ?? MediaQuery.of(context).size.width,
        height: (_height ?? 48),
        child: TapEffect(
          isClickable: !_loading,
          onClick: _loading ? null : _onTap,
          child: MaterialButton(
            height: _height ?? 48,
            color: _isOutlined ? Colors.transparent : (_color ?? ColorResources.primaryColor2700),
            highlightElevation: 0,
            onPressed: _loading ? () {} : _onTap,
            padding: !_widerPadding
                ? EdgeInsets.symmetric(vertical: 4, horizontal: 8)
                : EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            elevation: 1,
            shape: _isRounded
                ? RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(_buttonRadius ?? 12),
                side: BorderSide(
                  color: _borderColor ?? Colors.transparent,
                  width: 1.0,
                ))
                : RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(_buttonRadius ?? 12),
              side: BorderSide(
                color: Colors.grey.shade300,
                width: 1.0,
              ),
            ),
            child: _loading
                ? Padding(
              padding: EdgeInsets.all(6),
              child: LoadingSpinner(color: _loadColor ?? Colors.white),
            )
                : _title != null
                ? Center(
              child: Row(
                mainAxisAlignment: _mainAxis == true
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  (_icon == null)
                      ? const SizedBox()
                      : Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 8),
                    child: SVGIcon(
                      _icon,
                      width: 24,
                      height: 24,
                      color: _iconColor,
                    ),
                  ),
                  SizedBox(
                    width: 6,
                  ),
                  Text(
                    _title,
                    style: TextStyles().getTitleStyle()
                        .copyWith(
                        fontSize: _fontSize ?? 16,
                        color: _textColor ?? Colors.white),
                  ),
                ],
              ),
            )
                : _child ?? const SizedBox(),
          ),
        ),
      ),
    );
  }
}
