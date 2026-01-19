
import 'package:flutter/material.dart';

class ResetPassViewModel extends ChangeNotifier{

  final accMailCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirnNewCtrl = TextEditingController();

  bool obscurePassword= true;

  void onToggle(){
    obscurePassword = !obscurePassword;
    notifyListeners();
  }
}