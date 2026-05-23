

import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'color_theme.dart';
import 'form_field_theme.dart';
import 'text_theme.dart';

final ThemeData darkTheme = ThemeData(

    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
        seedColor: ColorTools.primary,
        brightness: Brightness.dark,
        primary: ColorTools.primary,
        secondary: const Color(0xFF90CAF9),
        surface: const Color(0xFF0A1628),
      onSurface: ColorTools.surface
    ),
    // useMaterial3: 3,
    primaryColor: ColorTools.defaultBtn,
    scaffoldBackgroundColor: ColorTheme.backgroundDark,
    cardColor: ColorTools.cardDark,
    cardTheme: CardThemeData(
      elevation: 0,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: const Color(0xFF0F2137),
    ),
    iconTheme: const IconThemeData(
        color: ColorTools.foreColor,

    ),

    // colorScheme: const ColorScheme.light(
    //     brightness: Brightness.dark,
    //     primary: ColorTools.primary,
    //     secondary: ColorTheme.accents,
    // ),

    appBarTheme: AppBarTheme(
        backgroundColor: ColorTools.darkBg,
        foregroundColor: ColorTools.defaultBtn,
        elevation: 0
    ),

    textTheme: TextTheme(
        headlineLarge: DarkTextTheme.headings,
        headlineMedium: DarkTextTheme.subHead,
        bodyMedium: DarkTextTheme.body,
        bodySmall: DarkTextTheme.small,
        bodyLarge: DarkTextTheme.medium
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ColorTools.primary
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            backgroundColor: ColorTools.primaryGrey,
            // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            textStyle: DarkTextTheme.body.copyWith(color: ColorTools.defaultBtn)
        )
    ),
    inputDecorationTheme: BFormTheme.darkInputTheme,
    dividerTheme: DividerThemeData(
        color: ColorTools.defaultBtn
    ),
    listTileTheme: ListTileThemeData(
        textColor: DarkTextTheme.small.color,
        iconColor: ColorTools.defaultBtn,
        tileColor: Colors.transparent
    )


);