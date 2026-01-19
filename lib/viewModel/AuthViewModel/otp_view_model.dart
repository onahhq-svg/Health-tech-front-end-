
import 'package:flutter/material.dart';

class OtpViewModel extends ChangeNotifier{
  final otpCtrl = TextEditingController();
  
  final int pinBoxMax = 6;
  bool inCorrectCode = true;

  
 void countDown(int count){
    count--;
    notifyListeners();
 }
  
}