import 'package:flutter/material.dart';
import 'package:space/core/color/app_color.dart';
import 'package:space/core/style/app_style.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: AppColor.black,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.red,
        foregroundColor: AppColor.white,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(1000),
        ),
        textStyle: AppStyle.font20whiteBold,
        elevation: 0,
      ),
    )
  );
}