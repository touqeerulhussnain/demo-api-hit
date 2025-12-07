import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';
import '../core/constants/app_styles.dart';
import '../core/utils/app_responsiveness.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.title,
    this.isLoading = false,
    this.isExpanded = false,
    required this.backgroundColor,
    this.borderColor,
    required this.onPress,
    this.loaderColor = AppColors.black,
    this.iconPath,
    this.borderRadius,
    this.height = 52,
    this.padding,
    this.textStyle,
    this.borderWidth = 1,
    this.prefixIcon,
  });
  final String title;
  final Color backgroundColor;
  final Color? borderColor;
  final Color loaderColor;
  final bool isLoading;
  final bool isExpanded;
  final Function() onPress;
  final Widget? iconPath;
  final double height;
  final double? borderRadius;
  final double borderWidth;
  final String? prefixIcon;
  final EdgeInsets? padding;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return isExpanded ? Row(children: [Expanded(child: _button())]) : _button();
  }

  Widget _button() {
    return Container(
      height: height,
      padding:padding,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            side: borderColor != null
                ? BorderSide(color: borderColor!, width: borderWidth)
                : BorderSide.none,
            borderRadius: BorderRadiusGeometry.circular(
              borderRadius ?? AppSizes.radius16,
            ),
          ),
        ),
        onPressed: onPress,
        label: isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: loaderColor,
                  strokeWidth: 2,
                ),
              )
            : Text(
                title,
                style:
                    textStyle ??
                    AppStyles.primaryStyle(
                      fontWeight: AppStyles.w500,
                      color: AppColors.white,
                    ),
              ),

        icon: iconPath,
      ),
    );
  }
}
