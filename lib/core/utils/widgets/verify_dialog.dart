import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';

class VerifyDialog{

  Future<dynamic> verifiedDialog(BuildContext context, String message) {
    return showDialog(
      context: context,
      builder: ((context) => AlertDialog(
        backgroundColor: ColorTools.primary,
        contentTextStyle: TextStyle(color: Colors.white),
        title: Icon(Icons.verified, color: Colors.white, size: 70),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
             message,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            Text(
              'Successfully',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            MButton(
              label: "Continue",
              onPress: () {
                Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (routes)=> false);
              },
              textColor: Colors.black,
              color: Colors.white,
            ),
          ],
        ),
      )),
    );
  }
}