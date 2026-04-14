import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';

class GradientCont extends StatelessWidget {
  const GradientCont({
    required this.alignment,
    required this.child,
    this.focalAlignment = Alignment.topRight,
    super.key});

  final Alignment alignment;
  final Alignment focalAlignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
       padding: const EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [
                    Colors.blue.shade300,
                    Theme.of(context).scaffoldBackgroundColor,
                    Theme.of(context).scaffoldBackgroundColor,
                  ], radius: 1.5, 
                  center: alignment,
                  focal: focalAlignment
                  )
                ),
                child: child,
    );
  }
}

class SmallGradient extends StatelessWidget {
  final Widget? child;
  final double height;
  const SmallGradient({super.key, this.child, this.height = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          ColorTools.topGrad,
          ColorTools.downGrad
        ],end: Alignment.bottomCenter, begin: Alignment.topCenter)
      ),
      child: child,
    );
  }
}
