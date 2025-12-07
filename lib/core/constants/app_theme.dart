import 'package:flutter/material.dart';
import '/core/constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData ligthTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.black),
    scaffoldBackgroundColor: AppColors.backgroundColor,
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.black,
      refreshBackgroundColor: AppColors.white,
    ),
    textSelectionTheme: TextSelectionThemeData(cursorColor: AppColors.black),
    appBarTheme: AppBarTheme(
      color: AppColors.backgroundColor,
      surfaceTintColor: AppColors.transparent,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(),
    ),
  );
}
