
import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'color_theme.dart';
import 'form_field_theme.dart';
import 'text_theme.dart';

final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorTools.primary,
      brightness: Brightness.light,
      primary: ColorTools.primary,
      secondary: ColorTheme.accents,
      onSurface: ColorTools.onSurface,
      surface: const Color(0xFFF8FBFF),
    ),

  primaryColor: ColorTools.primary,
  scaffoldBackgroundColor: ColorTheme.backgroundLight,
  cardColor: ColorTools.cardLight,
    cardTheme: CardThemeData(
      elevation: 0,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: ColorTools.cardLight,
    ),


  appBarTheme: AppBarTheme(
    backgroundColor: ColorTools.primary,
    foregroundColor: ColorTools.defaultBtn,
    elevation: 0
  ),

  textTheme: TextTheme(
    headlineLarge: LightTextTheme.headings,
    headlineMedium: LightTextTheme.subHead,
    bodyMedium: LightTextTheme.body,
    bodySmall: LightTextTheme.small,
    bodyLarge: LightTextTheme.medium
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: ColorTools.primary
  ),
iconTheme: IconThemeData(color: ColorTools.darkBg),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: ColorTools.buttonHover,
      // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      textStyle: LightTextTheme.body.copyWith(color: ColorTools.buttonHover)
    )
  ),
  inputDecorationTheme: BFormTheme.lightInputTheme,
  dividerTheme: DividerThemeData(
    color: ColorTools.darkBg
  ),

    listTileTheme: ListTileThemeData(
        textColor: LightTextTheme.small.color,
        iconColor: ColorTools.darkBg,
        tileColor: Colors.transparent
    )


);