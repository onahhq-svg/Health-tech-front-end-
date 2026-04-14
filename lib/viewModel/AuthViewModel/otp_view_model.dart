import 'dart:async';

import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/widgets/verify_dialog.dart';

class OtpViewModel extends ChangeNotifier{

  TextEditingController otpCtrl = TextEditingController();

  int _seconds = 30;
  bool _inCorrectCode = false;
  Timer? _timer;

  int get seconds => _seconds;
  bool get inCorrectCode => _inCorrectCode;

  void startTimer(){
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer){
      if(_seconds > 0){
        _seconds--;
        // print(_seconds);
        notifyListeners();
      }else{
        timer.cancel();
      }
    });
  }

  void resetTimer(){
    _timer?.cancel();
    _seconds= 30;
    _inCorrectCode = false;
    notifyListeners();
  }
  void cancelTimer(){
    _timer?.cancel();
  }

  void validateOtp(BuildContext context, String text)async{
    if(text == '123456'){
      VerifyDialog().verifiedDialog(context,  "Account created", () {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainScreen, (routes)=> false);
      });
    }else{
      _inCorrectCode = true;
      text = '';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _timer?.cancel();
    super.dispose();
  }


}