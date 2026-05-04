import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../core/helpers/utils/custom_themes.dart';
import '../../svg_icon.dart';

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }
}

class CustomTextFormFiled extends StatefulWidget {
  final Widget? widget;
  final bool? readOnly;
  final String? image;
  final String? defaultValue;
  final String? icon;
  final void Function()? iconOnTap;
  final void Function()? imageOnTap;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final String? hintText;
  final String? validationMSG;
  final String? suffixText;
  final String? prefixText;
  final Widget? suffixWidget;
  final Widget? prefixWidget;
  final List<TextInputFormatter>? formatter;
  // final String? validationMSG;
  final double? height;
  final double? imageWidth;
  final double? imageHeight;
  final double? iconWidth;
  final double? iconHeight;
  final double? paddingHorizontal;
  final int? maxLines;
  final double? borderWidth;
  final double? borderRadius;
  final Color? backGroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final Color? hintColor;
  final Color? imageColor;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final TextAlign? textAlign;
  final String? Function(String?)? validator;

  const CustomTextFormFiled(
      {super.key,
        this.widget,
        this.image,
        this.hintText,
        this.controller,
        this.textInputAction,
        this.textInputType,
        this.height,
        this.backGroundColor,
        this.borderColor,
        this.icon,
        this.iconColor,
        this.hintColor,
        this.readOnly,
        this.validationMSG,
        this.borderWidth,
        this.borderRadius,
        this.defaultValue,
        this.formatter,
        this.maxLines,
        this.paddingHorizontal,
        this.iconOnTap,
        this.imageOnTap,
        this.imageWidth,
        this.imageHeight,
        this.iconWidth,
        this.iconHeight,
        this.onTap,
        this.onChanged,
        this.suffixText,
        this.prefixText,
        this.suffixWidget,
        this.prefixWidget,
        this.textAlign,
        this.imageColor,
        this.validator});

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
  @override
  void initState() {
    super.initState();
    if (widget.defaultValue != null && widget.controller != null) {
      widget.controller!.text = widget.defaultValue!;
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      offset: Offset(0, 4), // ظل من الأسفل
                      blurRadius: 4,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: TextFormField(
                  textAlign: widget.textAlign ?? TextAlign.start,
                  onChanged: widget.onChanged,
                  onTap: widget.onTap,
                  validator: widget.validator, // يجب أن يكون لديك Validator مخصص
                  autovalidateMode: AutovalidateMode.onUserInteraction, // عرض الأخطاء تلقائياً عند التفاعل
                  readOnly: widget.readOnly ?? false,
                  inputFormatters: widget.formatter ??
                      [LengthLimitingTextInputFormatter(500)],
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                        vertical: widget.height ?? 12,
                        horizontal: widget.paddingHorizontal ?? 8),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: widget.borderWidth ?? 1,
                          color: widget.borderColor ?? Colors.transparent),
                      borderRadius:
                      BorderRadius.circular(widget.borderRadius ?? 12),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          width: 1, color: Colors.redAccent),
                      borderRadius:
                      BorderRadius.circular(widget.borderRadius ?? 12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: widget.borderWidth ?? 2,
                          color:
                          widget.borderColor ?? ColorResources.primaryColor2700),
                      borderRadius:
                      BorderRadius.circular(widget.borderRadius ?? 10),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: widget.borderWidth ?? 1,
                          color: Colors.redAccent),
                      borderRadius:
                      BorderRadius.circular(widget.borderRadius ?? 10),
                    ),
                    errorStyle: TextStyles()
                        .getSupTitleStyle(fontSize: 10)
                        .copyWith(color: Colors.red), // تخصيص ستايل الخطأ
                    errorMaxLines: 3, // عرض أكثر من سطر لرسائل التحقق الطويلة
                    suffix: widget.suffixWidget,
                    prefix: widget.prefixWidget,
                    suffixText: widget.suffixText,
                    prefixText: widget.prefixText,
                    suffixIcon: widget.image == null
                        ? const SizedBox()
                        : GestureDetector(
                      onTap: widget.imageOnTap,
                      child: widget.imageColor == null
                          ? SVGIcon(
                        widget.image ?? '',
                        width: (widget.imageWidth ?? 20),
                        height: (widget.imageHeight ?? 20),
                      )
                          : SVGIcon(
                        widget.image ?? '',
                        width: (widget.imageWidth ?? 24),
                        height: (widget.imageHeight ?? 24),
                        color: Colors.black,
                      ),
                    ),
                    prefixIcon: widget.icon == null
                        ? null
                        : GestureDetector(
                      onTap: widget.iconOnTap,
                      child: SVGIcon(
                        widget.icon ?? '',
                        width: (widget.iconWidth ?? 32),
                        height: (widget.iconHeight ?? 32),
                      ),
                    ),
                    hintText: widget.hintText,
                    hintStyle: TextStyles().getTitleStyle(fontSize: 16).copyWith(
                      color: widget.hintColor ?? ColorResources.hintText,
                    ),
                  ),
                  maxLines: widget.maxLines ?? 1,
                  controller: widget.controller,
                  textInputAction: widget.textInputAction,
                  keyboardType: widget.textInputType ?? TextInputType.text,
                  cursorColor: ColorResources.primaryColor2700,
                  style: TextStyles()
                      .getTitleStyle(fontSize: 16)
                      .copyWith(color: widget.hintColor ?? ColorResources.black),
                  onSaved: (newValue) {},
                ),
              ),
            ),
            Container(
              child: widget.widget,
            ),
          ],
        ),
      ],
    );
  }
}
