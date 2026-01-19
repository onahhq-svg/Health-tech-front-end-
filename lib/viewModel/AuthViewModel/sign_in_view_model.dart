import 'package:flutter/material.dart';

class SignInViewModel extends ChangeNotifier {
  final fullNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  bool emailError = false;
  bool minLength = false;
  bool upperCase = false;
  bool specialChar = false;
  bool nameError = false;
  bool filled = false;
  bool agreed = false;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void agreeToTerm(){
    agreed = !agreed;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    obscureConfirmPassword = !obscureConfirmPassword;
    notifyListeners();
  }

  void validateEmail(String value) {
    emailError = !RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(value);
    notifyListeners();
  }

  void validatePassword(String value) {
    minLength = value.length >= 8;
    upperCase = RegExp(r'[A-Z]').hasMatch(value);
    specialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);
    notifyListeners();
  }

  void validateName(String value){
    nameError = value.length > 3;
    notifyListeners();
  }

  bool get isFormValid {
    nameError = fullNameCtrl.text.isNotEmpty;
    return fullNameCtrl.text.isNotEmpty &&
        !emailError &&
        minLength &&
        upperCase &&
        specialChar &&
        !agreed &&
        passwordCtrl.text == confirmPasswordCtrl.text;
        
  }

  @override
  void dispose() {
    fullNameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.dispose();
  }
}
