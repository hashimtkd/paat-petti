import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.scaffoldColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffoldColor,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.bottomNavBarColor,
      selectedItemColor: AppColors.bottomSelectedButton,
      unselectedItemColor: AppColors.bottomUnSelectedButton,
      elevation: 5,
    ),
  );
}
