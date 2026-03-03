
import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'color_theme.dart';


class LightTextTheme{

  static const TextStyle headings = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
      color: ColorTheme.textLight
  );
  static const TextStyle subHead = TextStyle(
      fontSize: 25,
      fontWeight: FontWeight.bold,
      color: ColorTools.darkBg
  );
  static const TextStyle body = TextStyle(
      fontSize: 17,
     color: ColorTheme.textLight
  );

  static const TextStyle small = TextStyle(
      fontSize: 13,
      color: ColorTheme.textLight
  );
  static const TextStyle medium = TextStyle(
      fontSize: 20,
      color: ColorTheme.textLight
  );


}

class DarkTextTheme{

  static const TextStyle headings = TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: ColorTheme.textDark
  );
  static const TextStyle subHead = TextStyle(
      fontSize: 25,
      fontWeight: FontWeight.bold,
      color: ColorTheme.textDark
  );
  static const TextStyle body = TextStyle(
      fontSize: 17,
      color: ColorTheme.textDark
  );

  static const TextStyle small = TextStyle(
      fontSize: 13,
      color: ColorTheme.textDark
  );
  static const TextStyle medium = TextStyle(
      fontSize: 20,
      color: ColorTheme.textDark
  );

}