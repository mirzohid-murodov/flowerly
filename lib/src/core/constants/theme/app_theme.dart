import 'package:flutter/material.dart';
import '../color/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
      colorScheme: ColorScheme.light(primary: AppColors.primary),
      scaffoldBackgroundColor: AppColors.light
  );

  static ThemeData get dark => ThemeData(
      colorScheme: ColorScheme.dark(primary: AppColors.primary),
      scaffoldBackgroundColor: AppColors.dark
  );
}