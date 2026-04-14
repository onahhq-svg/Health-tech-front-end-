import 'dart:async';

import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/constant/app_size.dart';
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/custom_rich_text.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/widgets/otpBox.dart';
import 'package:leli/viewModel/AuthViewModel/otp_view_model.dart';
import 'package:provider/provider.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/utils/widgets/mbtn.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpCtrl = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    Future.microtask(() {
      context.read<OtpViewModel>().startTimer();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final otp = context.watch<OtpViewModel>();
    final readOtp = context.read<OtpViewModel>();

    return Scaffold(
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.bottomCenter,
          focalAlignment: Alignment.bottomLeft,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 50,),
                Text(
                  AppText.verifyTitle,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
                Text(
                  AppText.verifySub,
                  style: TextStyle(wordSpacing: 3, fontSize: 15),
                ),
                SizedBox(height: 20),
                Text(AppText.verifyCont),
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: AppSizes.middleText,
                      wordSpacing: 3,
                    ),
                    children: [
                      TextSpan(
                        text: "sample@gmail.com ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: AppText.mailSam),
                    ],
                  ),
                ),
                Text(AppText.mailcont),
                SizedBox(height: 20.0),
                // PinCodeTextField with 6 boxes
                PinCodeBox(pinBoxMax: 6, otpCtrl: otpCtrl),

                const SizedBox(height: 10.0),
                otp.inCorrectCode ?
                      // ? Row(
                      //     children: [
                      //       Text(
                      //         "Incorrect code! please try again",
                      //         style: TextStyle(color: Colors.red),
                      //       ),
                      //       Spacer(),
                      //       Text(
                      //         "Resend",
                      //         style: TextStyle(
                      //           fontWeight: FontWeight.bold,
                      //           color: Colors.blue,
                      //         ),
                      //       ),
                      //     ],
                      //   )
                      CustomRichText(
                        title: 'Incorrect code! please try again ',
                        subtitle: 'Resend',
                        onPressed: () {readOtp.resetTimer();
                        readOtp.startTimer(); }
                      )
                    : Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                          children: [
                            Text(AppText.noCode),
                            InkWell(
                                onTap: () {readOtp.resetTimer(); readOtp.startTimer();},
                                child: const Text(' Resend', style: TextStyle(color: ColorTools.primary),)),
                            const Spacer(),
                            Consumer<OtpViewModel>(
                              builder: (context, count, child) {
                                return Text('00:${count.seconds.toString()}');
                              }
                            ),
                          ],
                        ),
                    ),
                SizedBox(height: 30),
                // This show the verified dialog box when successfully verified
                MButton(
                  label: "Verify and continue",
                  loading: context.watch<LoaderHelper>().loading,
                  onPress: () async {
                    FocusScope.of(context).unfocus();
                    if (otpCtrl.text.length == 6) {
                      await context.read<LoaderHelper>().runWithHelper(() {
                        readOtp.validateOtp(context, otpCtrl.text);
                        readOtp.cancelTimer();
                      });
                      otpCtrl.text = '';
                    } else {
                      CustomSnackbar.errorSnack(context, 'Fill all the boxes');
                    }

                  },
                  color: ColorTools.defaultBtn,
                  textColor: Colors.black,
                ),
                // This show the verified dialog box when successfully verified
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () {
                    Navigator.popAndPushNamed(context, AppRoutes.login);
                  },
                  child: const Text(
                    "Back to Login",
                    style: TextStyle(color: ColorTools.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
