import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';

import '../../../utils/custom_themes.dart';


class CustomTextFormFiledPassword extends StatefulWidget {
  final Widget? widget;
  final Widget? suffixData;
  final bool isDark;
  final bool? readOnly;
  final String? image;
  final String? defaultValue;
  final String? icon;
  final String? hintText;
  final String? validationMSG;
  final IconData? suffixIconData;
  // final String? validationMSG;
  final double? height;
  final double? borderWidth;
  final double? borderRadius;
  final Color? backGroundColor;
  final Color? borderColor;
  final Color? hintColor;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final String? Function(String?)? validator;

  const CustomTextFormFiledPassword(
      {super.key,
        this.widget,
        this.image,
        this.hintText,
        this.isDark = false,
        this.controller,
        this.textInputAction,
        this.textInputType,
        this.height,
        this.backGroundColor,
        this.borderColor,
        this.icon,
        this.hintColor,
        this.readOnly,
        this.validationMSG,
        this.borderWidth,
        this.borderRadius,
        this.defaultValue,
        this.suffixData,
        this.suffixIconData, this.validator});

  @override
  State<CustomTextFormFiledPassword> createState() =>
      _CustomTextFormFiledPasswordState();
}

class _CustomTextFormFiledPasswordState
    extends State<CustomTextFormFiledPassword> {
  bool _showPassword = true;
  @override
  void initState() {
    super.initState();
    if (widget.defaultValue != null && widget.controller != null) {
      widget.controller!.text = widget.defaultValue!;
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(0, 4), // ظل من الأسفل
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
      ),
      child: TextFormField(
        validator: widget.validator?? (value) {
          if (value == null || value.isEmpty) {
            return 'يرجى إدخال كلمة المرور';
          }
          if (value.length < 8) {
            return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
          }
          return null; // Validation passed
        },
        readOnly: widget.readOnly == null ? false : true,
        autofocus: false,
        obscureText: _showPassword,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
              vertical: widget.height ?? 14, horizontal: 12),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none, //<-- SEE HERE
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
          ),
          errorStyle: TextStyles()
              .getSupTitleStyle(fontSize: 10)
              .copyWith(color: Colors.red),
          errorBorder: OutlineInputBorder(
            //<-- SEE HERE

            borderSide: BorderSide(
                width: widget.borderWidth ?? 1, color: Colors.redAccent),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
          ),
          focusedBorder: OutlineInputBorder(
            //<-- SEE HERE
            borderSide: BorderSide(
                width: widget.borderWidth ?? 1,
                color: widget.borderColor ?? ColorResources.primaryColor2700),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
          ),
          focusedErrorBorder: OutlineInputBorder(
            //<-- SEE HERE
            borderSide: BorderSide(
                width: widget.borderWidth ?? 1,
                color: widget.borderColor ?? ColorResources.primaryColor2700),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
          ),
          // enabledBorder: InputBorder.none,
          border: InputBorder.none,
          // focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          // errorBorder: InputBorder.none,
          focusColor: Colors.transparent,
          suffixIcon: widget.suffixData != null
              ? Container(
            width: 50,
            alignment: Alignment.center,
            child: widget.suffixData,
          )
              : (widget.suffixData ??
              (widget.suffixIconData == null
                  ? null
                  : Icon(
                widget.suffixIconData,
                color: Theme.of(context).primaryColor,
              ))) ??
              IconButton(
                icon: Icon(
                    _showPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: widget.isDark
                        ? Theme.of(context).cardColor
                        : Colors.black54),
                onPressed: () {
                  _togglePasswordVisibility();
                },
              ),
          hintText: widget.hintText,
          hintStyle: TextStyles().getTitleStyle(fontSize: 16).copyWith(
            color: widget.hintColor ?? ColorResources.hintText,
          ),
        ),
        controller: widget.controller,
        textInputAction: widget.textInputAction,
        keyboardType: widget.textInputType ?? TextInputType.text,
        cursorColor: ColorResources.primaryColor2700,
        style: TextStyles()
            .getTitleStyle(fontSize: 16)
            .copyWith(
          color: widget.hintColor ?? ColorResources.black,
        ),
        onSaved: (newValue) {},
      ),
    );
  }

  void _togglePasswordVisibility() {
    setState(() {
      _showPassword = !_showPassword;
    });
  }
}
