import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';

class MButton extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;
  const MButton({
    super.key,
    required this.label,
    required this.onPress,
    this.color,
    this.textColor,
  });
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? ColorTools.primary,
          foregroundColor: textColor ?? ColorTools.foreColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

// Online Buttons e.g Google, Apple, Facebook
class OnlineBtn extends StatelessWidget {
  const OnlineBtn({required this.icon, required this.onPressed, this.color, super.key,});

  final IconData icon;
  final VoidCallback onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: 80,
      child: Center(
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, size: 27, color: color ??Colors.blue),
          style: IconButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            side: BorderSide(color: ColorTools.defaultBtn, width: 1.0),
          ),
        ),
      ),
    );
  }
}
