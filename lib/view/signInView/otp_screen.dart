
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:leli/core/constant/app_size.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/otpBox.dart';
import 'package:leli/viewModel/AuthViewModel/otp_view_model.dart';
import 'package:provider/provider.dart';

import '../../core/constant/app_colors.dart';
import '../../core/constant/strings.dart';
import '../../core/utils/widgets/mbtn.dart';


class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  @override
  Widget build(BuildContext context) {
    final otp = context.watch<OtpViewModel>();
  
    //  Timer.periodic(Duration(seconds: 20), (timer) {
    //   if(otp.otpCtrl.text.isNotEmpty){
    //     timer.cancel();
    //   } else {
    //     otp.countDown(timer.tick);
    //   }
    // });

    return Scaffold(
      body: SafeArea(
        child: GradientCont(
          alignment: Alignment.bottomCenter,
          focalAlignment: Alignment.bottomLeft,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(15, 0, 15, 15),
            child: Column(
              children: [
                Text(AppText.verifyTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),),
                Text(AppText.verifySub, style: TextStyle(wordSpacing: 3, fontSize: 15),),
                SizedBox(height: 20),
                Text(AppText.verifyCont),
                 Text.rich(
                        TextSpan(
                            style:TextStyle(fontSize: AppSizes.middleText, wordSpacing: 3),
                            children: [
                              // TextSpan(text: "00:${controller}"),
                              TextSpan(text: "sample@gmail.com ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                              TextSpan(text: AppText.mailSam),
                            ]
                        ),
                    ),
                Text(AppText.mailcont),
                SizedBox(height: 10.0,),
                // PinCodeTextField with 6 boxes
                PinCodeBox(pinBoxMax: otp.pinBoxMax, otpCtrl: otp.otpCtrl),

                const SizedBox(height: 5.0,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    otp.inCorrectCode? Column(
                      children: [
                        Text("Incorrect code! please try again", style: TextStyle(color: Colors.red),),
                        Text( "Resend", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue))
                      ],
                    ):
                    Text.rich(
                        TextSpan(
                            style:TextStyle(fontSize: AppSizes.middleText, wordSpacing: 3),
                            children: [
                              TextSpan(text: AppText.noCode),
                              // TextSpan(text: "00:${controller}"),
                              TextSpan(text: "Resend", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue))
                            ]
                        ),
                    ),
                    // Text("")
                  ],
                ),
                SizedBox(height: 20,),
                // This show the vrified dialog box when successfully verified
                MButton(label: "Verify and continue", onPress: (){
                verifiedDialog(context);
              }, 
              color: ColorTools.defaultBtn, textColor: Colors.black,),
              // This show the vrified dialog box when successfully verified
              TextButton(onPressed: (){}, child: Text("Back to Login", style: TextStyle(color: ColorTools.primary),))
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> verifiedDialog(BuildContext context) {
    return showDialog(context: context, builder: ((context)=>AlertDialog(
                backgroundColor: ColorTools.primary,
                contentTextStyle: TextStyle(color: Colors.white),
                title: Icon(Icons.verified, color: Colors.white, size: 70,),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Account created", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),),
                    Text("Successfully", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    MButton(label: "Continue", onPress: (){}, textColor: Colors.black, color: Colors.white,)
                  ],
                ),
              )));
  }
}
