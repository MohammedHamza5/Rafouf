import 'package:flutter/material.dart';
import 'package:rafouf/core/themes/color_manager.dart';
import 'package:rafouf/core/themes/font_manager.dart';
import 'package:rafouf/core/themes/style_manager.dart';
import 'package:rafouf/core/themes/values_manager.dart';

ThemeData getApplicationTheme() => ThemeData(
  // main colors of the app
  primaryColor: ColorManager.primary,
  primaryColorLight: ColorManager.lightGreen,
  primaryColorDark: ColorManager.darkGreen,
  disabledColor: ColorManager.gray,

  // card view theme
  cardTheme: CardThemeData(
    color: ColorManager.darkGreen,
    shadowColor: ColorManager.gray,
    elevation: AppSize.s4,
  ),

  // background color
  scaffoldBackgroundColor: ColorManager.primary,

  // font
  fontFamily: FontConstants.fontFamily,

  // app bar theme
  appBarTheme: AppBarTheme(
    centerTitle: true,
    color: ColorManager.primary,
    elevation: AppSize.s4,
    shadowColor: ColorManager.lightGreen1,
    titleTextStyle: getBoldStyle(
      color: ColorManager.white,
      fontSize: FontSize.s18,
    ),
  ),

  // Primary Button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: const StadiumBorder(),
      backgroundColor: ColorManager.lightGreen,
      foregroundColor: Colors.white,
      disabledBackgroundColor: ColorManager.gray,
      splashFactory: InkRipple.splashFactory,
      textStyle: getBoldStyle(fontSize: 16, color: Colors.white),
    ),
  ),

  // Secondary Button
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: getBoldStyle(fontSize: 16, color: ColorManager.lightGreen2),
      foregroundColor: ColorManager.lightGreen2,
      shape: const StadiumBorder(),
    ),
  ),

  // Text Theme
  textTheme: TextTheme(
    // Display (عناوين بارزة - شاشات رئيسية)
    displayLarge: getBoldStyle(
      fontSize: FontSize.s32,
      color: ColorManager.white,
    ),
    displayMedium: getBoldStyle(
      fontSize: FontSize.s24,
      color: ColorManager.white,
    ),
    displaySmall: getSemiBoldStyle(
      fontSize: FontSize.s20,
      color: ColorManager.white,
    ),

    // Headline (عناوين أقسام أو كروت)
    headlineLarge: getBoldStyle(
      fontSize: FontSize.s22,
      color: ColorManager.darkGreen,
    ),
    headlineMedium: getSemiBoldStyle(
      fontSize: FontSize.s18,
      color: ColorManager.darkGreen,
    ),
    headlineSmall: getMediumStyle(
      fontSize: FontSize.s16,
      color: ColorManager.darkGreen,
    ),

    // Title (أسماء عناصر مثل العناوين في القوائم)
    titleLarge: getMediumStyle(
      fontSize: FontSize.s16,
      color: ColorManager.darkGreen,
    ),
    titleMedium: getMediumStyle(
      fontSize: FontSize.s14,
      color: ColorManager.gray,
    ),
    titleSmall: getRegularStyle(
      fontSize: FontSize.s14,
      color: ColorManager.gray,
    ),

    // Body (نصوص شرح أو بيانات)
    bodyLarge: getRegularStyle(
      fontSize: FontSize.s16,
      color: ColorManager.gray,
    ),
    bodyMedium: getRegularStyle(
      fontSize: FontSize.s14,
      color: ColorManager.gray,
    ),
    bodySmall: getRegularStyle(
      fontSize: FontSize.s12,
      color: ColorManager.gray,
    ),

    // Label (نصوص الأزرار أو التاجز)
    labelLarge: getBoldStyle(fontSize: FontSize.s14, color: ColorManager.white),
    labelMedium: getMediumStyle(
      fontSize: FontSize.s12,
      color: ColorManager.white,
    ),
    labelSmall: getRegularStyle(
      fontSize: FontSize.s12,
      color: ColorManager.gray,
    ),
  ),

  // Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    contentPadding: const EdgeInsets.symmetric(
      vertical: AppPadding.p14,
      horizontal: AppPadding.p16,
    ),

    // Border when not focused
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSize.s8),
      borderSide: BorderSide(color: ColorManager.gray, width: AppSize.s1_5),
    ),

    // Border when focused
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSize.s8),
      borderSide: BorderSide(color: ColorManager.lightGreen, width: AppSize.s2),
    ),

    // Border when error
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSize.s8),
      borderSide: BorderSide(color: Colors.red, width: AppSize.s1_5),
    ),

    // Border when focused + error
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSize.s8),
      borderSide: BorderSide(color: Colors.redAccent, width: AppSize.s2),
    ),

    // Hint text style
    hintStyle: getRegularStyle(
      color: ColorManager.gray,
      fontSize: FontSize.s14,
    ),

    // Label style
    labelStyle: getMediumStyle(
      color: ColorManager.darkGreen,
      fontSize: FontSize.s14,
    ),

    // Error style
    errorStyle: getRegularStyle(color: Colors.red, fontSize: FontSize.s12),

    // Prefix icon color
    prefixIconColor: ColorManager.lightGreen,

    // Suffix icon color
    suffixIconColor: ColorManager.gray,
  ),
);
