
import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_colors.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({super.key});


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorTools.scaffoldBg,
      title: Center(child: Text('Do you want to continue your transaction?', textAlign: TextAlign.center,)),
      actions: [
        MButton(onPress: (){
        FocusScope.of(context).unfocus();
          }, label: 'Continue payment',),
          const SizedBox(height: 10,),
         // SizedBox(
         //   width: 250,
         //   child: CancelBtn(onPressed: (){
         //      // FocusScope.of(context).unfocus();
         //      // Get.back();
         //      // Get.back();
         //      FocusScope.of(context).unfocus();
         //    }),
         // ),

      ],
    );
  }
}
