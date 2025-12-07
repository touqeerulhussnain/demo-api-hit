import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_sizes.dart';

class AppStyles {
  AppStyles._();
  static final AppStyles _instance = AppStyles._();
  factory AppStyles() => _instance;

  static double ipadProSize = 8;
  static double ipadSize = 3;
  static double miniSize = -2;

  static const FontWeight w300 = FontWeight.w300;
  static const FontWeight w400 = FontWeight.w400;
  static const FontWeight w500 = FontWeight.w500;
  static const FontWeight w600 = FontWeight.w600;
  static const FontWeight w800 = FontWeight.w800;

  // static double getRelativeSize(double currentSize, {bool? ignore}) {
  //   if (ignore != null && ignore == true) return currentSize;
  //   if (AppResponsiveness.isIPadMiniSize()) return ipadSize + currentSize;
  //   if (AppResponsiveness.isIPadProSize()) return ipadProSize + currentSize;
  //   if (AppResponsiveness.isiPhoneMiniSize()) return miniSize + currentSize;
  //   return currentSize;
  // }

  static double getRelativeSizeTwo(
    double currentSize, {
    bool? ignore,
    required BuildContext? context,
  }) {
    if (context == null) {
      return currentSize;
    }
    if (ignore != null && ignore == true) return currentSize;

    final width = MediaQuery.of(context).size.width;
    double scaleFactor = 1.0;

    if (width < 400) {
      scaleFactor = 0.9;
    } else if (width < 600) {
      scaleFactor = 1.0;
    } else if (width <= 745) {
      scaleFactor = 1.1;
    } else {
      scaleFactor = 1.2;
    }

    return currentSize * scaleFactor;
  }

  static TextStyle primaryStyle({
    Color? color = AppColors.blackText,
    double fontSize = AppSizes.font17,
    FontWeight? fontWeight = w600,
    double? letterSpacing = -0.1,
    BuildContext? context,
  }) {
    return TextStyle(
      fontSize: getRelativeSizeTwo(fontSize, context: context),
      letterSpacing: letterSpacing,
      fontWeight: fontWeight ?? w600,
      color: color,
    );
  }

  static TextStyle secondaryStyle({
    double fontSize = AppSizes.font14,
    Color? color = AppColors.blackText,
    FontWeight? fontWeight = w400,
    BuildContext? context,
    double? letterSpacing = -0.1,
  }) {
    return TextStyle(
      letterSpacing: letterSpacing,
      fontSize: getRelativeSizeTwo(fontSize, context: context),
      fontWeight: fontWeight ?? w400,
      color: color,
    );
  }
}
