import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextFieldWidget extends StatefulWidget {
  final String? hintText;
  final String? titleText;
  final String? labelText;
  final TextAlign textAlign;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType inputType;
  final TextInputAction inputAction;
  final bool isPassword;
  final bool isAmount;
  final bool showCodePicker;
  final bool isRequiredFill;
  final bool readOnly;
  final bool filled;
  final void Function()? onTap;
  final void Function()? suffixOnTap;
  final void Function()? suffix2OnTap;
  final void Function()? prefixOnTap;
  final Function(String text)? onChanged;
  final String? Function(String?)? validator;
  final bool isEnabled;
  final int maxLines;
  final TextCapitalization capitalization;
  final double borderRadius;
  final String? prefixIcon;
  final String? suffixIcon;
  final String? suffixIcon2;
  final double suffixIconSize;
  final bool showBorder;
  final bool showLabelText;
  final String? countryDialCode;
  final double prefixHeight;
  final Color? borderColor;
  final List<TextInputFormatter>? inputFormatters;
  final Function(CountryCode countryCode)? onCountryChanged;
  final bool required;
  final Color? prefixColor;
  final Color? suffixColor;
  final Color? hintColor;
  final Widget? widget;
  final String? image;
  final String? defaultValue;
  final String? icon;
  final void Function()? iconOnTap;
  final void Function()? imageOnTap;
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
  final double? borderWidth;
  final Color? backGroundColor;
  final Color? iconColor;
  final Color? imageColor;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  const CustomTextFieldWidget({
    super.key,
    this.hintText = 'Write something...',
    this.controller,
    this.focusNode,
    this.titleText,
    this.nextFocus,
    this.isEnabled = true,
    this.borderColor,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.maxLines = 1,
    this.onChanged,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconSize = 12,
    this.capitalization = TextCapitalization.none,
    this.readOnly = false,
    this.isPassword = false,
    this.isAmount = false,
    this.showCodePicker = false,
    this.isRequiredFill = false,
    this.showLabelText = true,
    this.showBorder = false,
    this.filled = true,
    this.borderRadius = 8,
    this.prefixHeight = 50,
    this.countryDialCode,
    this.onCountryChanged,
    this.validator,
    this.inputFormatters,
    this.labelText,
    this.textAlign = TextAlign.start,
    this.required = false,
    this.suffixOnTap,
    this.suffix2OnTap,
    this.prefixOnTap,
    this.prefixColor,
    this.suffixColor,
    this.suffixIcon2,
    this.hintColor,
    this.widget,
    this.image,
    this.defaultValue,
    this.icon,
    this.iconOnTap,
    this.imageOnTap,
    this.validationMSG,
    this.suffixText,
    this.prefixText,
    this.suffixWidget,
    this.prefixWidget,
    this.formatter,
    this.height,
    this.imageWidth,
    this.imageHeight,
    this.iconWidth,
    this.iconHeight,
    this.paddingHorizontal,
    this.borderWidth,
    this.backGroundColor,
    this.iconColor,
    this.imageColor,
    this.textInputAction,
    this.textInputType,
  });

  @override
  State<CustomTextFieldWidget> createState() => _CustomTextFieldWidgetState();
}

class _CustomTextFieldWidgetState extends State<CustomTextFieldWidget> {
  final bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.titleText != null)
          RichText(
            text: TextSpan(
              text: widget.titleText ?? "",
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: const Color(0xFF202532),
              ),
              children: [
                if (widget.isRequiredFill)
                  TextSpan(
                    text: " *",
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.red,
                    ),
                  ),
              ],
            ),
          ),
        if (widget.titleText != null) const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                offset: Offset(0, 4), // ظل من الأسفل
                blurRadius: 4,
                spreadRadius: 0,
              ),
            ],
          ),
          child: TextFormField(
            maxLines: widget.maxLines,
            controller: widget.controller,
            focusNode: widget.focusNode,
            validator: widget.validator,
            textAlign: widget.textAlign,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: TextStyles()
                .getTitleStyle(fontSize: 16)
                .copyWith(color: widget.hintColor ?? Colors.black),
            textInputAction: widget.inputAction,

            keyboardType: widget.inputType,

            cursorColor: Theme.of(context).primaryColor,
            textCapitalization: widget.capitalization,
            enabled: widget.isEnabled,
            autofocus: false,
            autofillHints:
                widget.inputType == TextInputType.name
                    ? [AutofillHints.name]
                    : widget.inputType == TextInputType.emailAddress
                    ? [AutofillHints.email]
                    : widget.inputType == TextInputType.phone
                    ? [AutofillHints.telephoneNumber]
                    : widget.inputType == TextInputType.streetAddress
                    ? [AutofillHints.fullStreetAddress]
                    : widget.inputType == TextInputType.url
                    ? [AutofillHints.url]
                    : widget.inputType == TextInputType.visiblePassword
                    ? [AutofillHints.password]
                    : null,
            obscureText: widget.isPassword ? _obscureText : false,
            inputFormatters:
                widget.inputType == TextInputType.phone
                    ? <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                    ]
                    : widget.isAmount
                    ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))]
                    : widget.inputFormatters,
            decoration: InputDecoration(
              alignLabelWithHint: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? const Color(0xFFBFBFBF),
                  width: widget.showBorder ? 0 : .75,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                //<-- SEE HERE
                borderSide: BorderSide(
                  width: widget.borderWidth ?? 1,
                  color: widget.borderColor ?? ColorResources.primaryColor2700,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              hintText: widget.hintText,
              hintStyle: TextStyles()
                  .getTitleStyle(fontSize: 16)
                  .copyWith(color: widget.hintColor ?? ColorResources.hintText),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              prefixIcon:
                  widget.icon == null
                      ? null
                      : GestureDetector(
                        onTap: widget.iconOnTap,
                        child: SizedBox(
                          width: (widget.iconWidth ?? 20),
                          height: (widget.iconHeight ?? 20),
                          child: Center(
                            child: SvgPicture.asset(
                              widget.icon ?? '',
                              width: (widget.iconWidth ?? 20),
                              height: (widget.iconHeight ?? 20),
                            ),
                          ),
                        ),
                      ),
              suffixIcon:
                  widget.image == null
                      ? const SizedBox()
                      : GestureDetector(
                        onTap: widget.imageOnTap,
                        child:
                            widget.imageColor == null
                                ? SvgPicture.asset(
                                  widget.image ?? '',
                                  width: (widget.imageWidth ?? 20),
                                  height: (widget.imageHeight ?? 20),
                                )
                                : SvgPicture.asset(
                                  widget.image ?? '',
                                  width: (widget.imageWidth ?? 24),
                                  height: (widget.imageHeight ?? 24),
                                  colorFilter: ColorFilter.mode(
                                    Colors.black,
                                    BlendMode.srcIn,
                                  ),
                                ),
                      ),
            ),
            onFieldSubmitted:
                (text) =>
                    widget.nextFocus != null
                        ? FocusScope.of(context).requestFocus(widget.nextFocus)
                        : null,
            onChanged: widget.onChanged,
          ),
        ),
      ],
    );
  }
}
