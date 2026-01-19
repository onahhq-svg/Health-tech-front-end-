
import 'package:flutter/material.dart';

class LoginViewModel  extends ChangeNotifier {

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool mailError = false;
  bool passError = true;
  bool _isLoading = false;
  bool obscurePassword = true;

  bool get isLoading => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }


  void checktMail(String value){}
  void checkPass(String value){}

  bool get isFormValid {
    // mailError = emailCtrl.text.isEmpty;
    // passError = passwordCtrl.text.isEmpty;
    return emailCtrl.text.isNotEmpty &&
        passwordCtrl.text.isNotEmpty;
  }
}