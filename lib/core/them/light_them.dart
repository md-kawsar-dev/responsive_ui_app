import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primaryColor,
  scaffoldBackgroundColor: AppColors.whiteColor,
  appBarTheme: const AppBarTheme(
    elevation: 0,
    backgroundColor: AppColors.primaryColor,
    foregroundColor: AppColors.whiteColor,
  ),
  colorScheme: ColorScheme.light(
    primary: AppColors.primaryColor,
    secondary: AppColors.tealColor,
  ),
);
