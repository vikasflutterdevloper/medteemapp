import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
        background: AppColors.appWhite,
            scrim: AppColors.appColor,
      primary: AppColors.appBlack,
      onBackground: AppColors.appLightGray,
        surface: AppColors.appGray

    ),

  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
        background: AppColors.appNavi,
      scrim: AppColors.appColor2,
      primary: AppColors.appWhite,
      onBackground: AppColors.appNavi,
        surface: AppColors.appWhite
    ),
  );
}
