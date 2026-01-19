import 'package:flutter/material.dart';

class AppSizes {
  // text Size
  static const double normtext= 20;
  static const double middleText = 15;


}
// App Context Sizes
class SizeUtils {
  static late double screenWidth;
  static late double screenHeight;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    screenWidth = size.width;
    screenHeight = size.height;
  }

  static double scaleWidth(double value) => value * (screenWidth / 375);
  static double scaleHeight(double value) => value * (screenHeight / 812);
}