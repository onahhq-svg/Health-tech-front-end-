import 'package:flutter/material.dart';
import 'package:leli/core/tools/data_state.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/data/repositories/authRepo/auth_repo.dart';

class AuthProvider extends ChangeNotifier{

  final AuthRepository authRepo;
  AuthProvider(this.authRepo);

  final nameCtrl = TextEditingController();
  final mailCtrl = TextEditingController();
  final pwdCtrl = TextEditingController();
  final confirmPwdCtrl = TextEditingController();

  bool loginPwdError = true;
  bool minLength = false;
  bool upperCase = false;
  bool specialChar = false;
  bool _loading = false;

  bool get loading => _loading;

  void validatePassword(String value) {
    minLength = value.length >= 8;
    upperCase = RegExp(r'[A-Z]').hasMatch(value);
    specialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);
    notifyListeners();
  }
//Testing Validator




  // Future<void> registerUser(BuildContext context,) async {
  // _loading = true;
  //   try {
  //     final result = await authRepo.registerUser(
  //       name: nameCtrl.text,
  //       mail: mailCtrl.text,
  //       password: pwdCtrl.text,
  //       confirmPwd: confirmPwdCtrl.text,
  //       // phoneNumber: phoneNumber
  //     );
  //     // Handle the result as needed
  //     if(DataState is DataSuccess && result.data['status'] == 'success'){
  //       CustomSnackbar.successSnack(context: context, message: 'Sign up Successfuly');
  //     }
  //     else{
  //       CustomSnackbar.errorSnack(context, 'Some error occur');
  //     }
  //   } catch (e) {
  //     print(e);
  //   }finally{ _loading = false;}
  // notifyListeners();
  // }

}