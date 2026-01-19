import 'package:flutter/material.dart';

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
       padding: const EdgeInsets.only(top: 30),
          decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [
                    Colors.blue.shade300,
                    Colors.white,
                    Colors.white,
                  ], radius: 1.5, 
                  center: alignment,
                  focal: focalAlignment
                  )
                ),
                child: child,
    );
  }
}