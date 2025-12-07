// Custom Text Field Widget
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.validator,
    this.onFieldSubmitted,
    this.onChanged,
    this.hintText,
    this.margin,
    this.padding,
    this.textStyle,
    this.prefix,
    this.keyboardType,
    this.borderRadius = 16,
    this.height,
    this.width,
    this.maxLength,
    this.inputFormatters,
    this.suffix,
    this.maxLines = 1,
    this.enable = true,
    this.lableStyle,
    this.enabledBorderColor = AppColors.white,
    this.fillColor = AppColors.white,
    this.borderColor,
    this.contentPadding,
    this.focusNode,
    this.obscure = false,
  });

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? labelText;
  final String? hintText;
  final double borderRadius;
  final double? height;
  final EdgeInsets? contentPadding;
  final double? width;
  final Color enabledBorderColor;
  final Color fillColor;
  final Color? borderColor;
  final int? maxLength;
  final int? maxLines;
  final TextInputType? keyboardType;
  final Widget? prefix;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffix;
  final TextStyle? textStyle;
  final TextStyle? lableStyle;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final bool enable;
  final bool obscure;
  final FocusNode? focusNode;

  final void Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      height: height,
      width: width,
      padding: padding,
      // color: AppColors.red,
      alignment: Alignment.center,
      child: TextFormField(
        textInputAction: TextInputAction.done,
        obscureText: obscure,
        focusNode: focusNode,
        enabled: enable,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,
        obscuringCharacter: "●",
        onFieldSubmitted: onFieldSubmitted,
        maxLines: maxLines,
        maxLength: maxLength,
        controller: controller,
        style: textStyle ?? AppStyles.primaryStyle(color: AppColors.blackText),
        cursorColor: AppColors.black,
        cursorWidth: 1,
        decoration: InputDecoration(
          alignLabelWithHint: true,
          hintText: hintText,
          prefixIcon: prefix,
          labelText: labelText,
          errorStyle:
              lableStyle?.copyWith(color: AppColors.red) ??
              AppStyles.secondaryStyle(color: AppColors.red),
          labelStyle:
              lableStyle ??
              AppStyles.secondaryStyle(color: AppColors.blackText),
          suffixIcon: suffix,
          hintStyle: AppStyles.secondaryStyle(color: AppColors.black),
          filled: true,
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            // borderSide: BorderSide(width: 1, color: AppColors.borderColor),
          ),
          fillColor: fillColor,
          contentPadding:
              contentPadding ??
              const EdgeInsets.symmetric(
                horizontal: AppSizes.padding20,
                vertical: AppSizes.padding20,
              ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(
              width: 1,
              color: borderColor ?? AppColors.borderColor,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(
              width: 1,
              color: borderColor ?? AppColors.borderColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(
              width: 1,
              color: borderColor ?? AppColors.black,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(width: 1, color: AppColors.red),
          ),
        ),
      ),
    );
  }
}
