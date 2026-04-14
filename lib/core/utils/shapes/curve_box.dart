import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';


class CurveBox extends StatelessWidget {
  const CurveBox({
    super.key,
    this.child = const SizedBox.shrink(),
    this.height = 0.0,
    this.all=0.0,
    this.color,
    this.borderColor,
    this.borderWidth,
    this.topRadius,
    this.paddingAll = 0.0,
  });

  final Widget child;
  final double height;
  final double all;
  final Color? color;
  final double? borderWidth;
  final Color? borderColor;
  final double? topRadius;
  final double paddingAll ;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.all(paddingAll),
      width: double.infinity,
      margin: EdgeInsets.all(all),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? Colors.white, width: borderWidth ?? 0.0,),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(topRadius ?? 80), bottomRight: Radius.circular(100)),
       color: color ?? Theme.of(context).scaffoldBackgroundColor,
       
      ),
      child: child,
    );
  }
}