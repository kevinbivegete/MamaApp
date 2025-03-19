import 'package:flutter/material.dart';
import 'package:mama_app/config/constants/colors.dart';
import 'package:mama_app/config/theme/text_theme.dart';

abstract final class TAppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    textTheme: TTextThem.lightTextTheme,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      brightness: Brightness.light,
    ),
  );
  static ThemeData darkTheme = ThemeData.dark();
}
