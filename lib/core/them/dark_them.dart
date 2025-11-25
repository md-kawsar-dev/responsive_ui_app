import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.blackColor,
  scaffoldBackgroundColor: AppColors.blackColor,
  appBarTheme: const AppBarTheme(
    elevation: 0,
    backgroundColor: AppColors.blackColor,
    foregroundColor: AppColors.whiteColor,
  ),
  colorScheme: const ColorScheme.dark(
    primary: AppColors.blackColor,
    secondary: AppColors.tealColor,
  ),
);
