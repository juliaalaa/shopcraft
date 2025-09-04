import 'package:flutter/material.dart';
import 'package:shopping/theme/appcolors.dart';

class ThemeLightMode {
  static ThemeData lightMode = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColor.unselectColor,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
          color: AppColor.unselectColor,
          fontWeight: FontWeight.w500,
          fontSize: 22
      ),
      bodySmall: TextStyle(
          color: AppColor.primaryLightColor,
          fontWeight: FontWeight.w500,
          fontSize: 12
      ),

      titleLarge: TextStyle(
        color: AppColor.primaryLightColor,
        fontWeight: FontWeight.w500,
        fontSize: 34,
      ),
      titleMedium: TextStyle(
        color: AppColor.selectColor,
        fontWeight: FontWeight.w500,
        fontSize: 18
      )
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(AppColor.unselectColor),
        foregroundColor: MaterialStateProperty.all(
          AppColor.primaryLightColor,
        ),
        textStyle: MaterialStateProperty.all(
          TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}
