import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/constant/strings.dart';
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/core/utils/shapes/curve_box.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/widgets/form_widget.dart';
import 'package:leli/core/utils/widgets/verify_dialog.dart';
import 'package:leli/viewModel/AuthViewModel/auth_provider.dart';
import 'package:provider/provider.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/utils/widgets/mbtn.dart';
import '../../../core/validator/validator.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final formKey = GlobalKey<FormState>();
  final newPwdKey = GlobalKey<FormFieldState>();
  final confirmNewPwdKey = GlobalKey<FormFieldState>();
  final newPwdCtrl = TextEditingController();
  final confirmNewPwdCtrl = TextEditingController();
  bool pwdObscure = true;
  bool confirmPwdObscure = true;

  void togglePassword() {
    setState(() {
      pwdObscure = !pwdObscure;
    });
  }

  void toggleCfmPassword() {
    setState(() {
      confirmPwdObscure = !confirmPwdObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.topRight,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                Image(
                  image: AssetImage(AppText.smallLogo),
                  height: 100,
                ),
                SizedBox(height: 10),
                Text(
                  AppText.createNew,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    fontFamily: 'Poppins',
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: Text(AppText.otherPass, textAlign: TextAlign.center),
                ),
                const SizedBox(height: 20.0),

                CurveBox(
                  height: 400,
                  all: 0,
                  borderWidth: 1.0,
                  borderColor: Colors.blue.shade50,
                  paddingAll: 8.0,
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 25.0),

                        const Text(
                          "New Password",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10.0),
                        //New Password Field
                        FormWidget(
                          hintText: 'New Password',
                          fieldKey: newPwdKey,
                          valController: newPwdCtrl,
                          obscure: pwdObscure,
                          validator: (val) {p.validatePassword(val!);},
                          onChanged: (val) => newPwdKey.currentState?.validate(),
                          suffixIcon: IconButton(
                            onPressed: () => togglePassword(),
                            icon: pwdObscure
                                ? Icon(Icons.visibility_outlined)
                                : Icon(Icons.visibility_off_outlined),
                          ),
                        ),

                        const SizedBox(height: 10.0),
                        const Text(
                          "Confirm New Password",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10.0),
                        //Confirm Password Field
                        FormWidget(
                          hintText: 'Confirm new Password',
                          fieldKey: confirmNewPwdKey,
                          valController: confirmNewPwdCtrl,
                          obscure: confirmPwdObscure,
                          validator: (val) => Validator.validateConfirmPassword(firstPassword: newPwdCtrl.text, value: val),
                          onChanged: (val) => confirmNewPwdKey.currentState?.validate(),
                          suffixIcon: IconButton(
                            onPressed: () => toggleCfmPassword(),
                            icon: confirmPwdObscure
                                ? Icon(Icons.visibility_outlined)
                                : Icon(Icons.visibility_off_outlined),
                          ),
                        ),

                        const SizedBox(height: 25),
                        MButton(
                          onPress: () {
                            if(newPwdCtrl.text.isNotEmpty && confirmNewPwdCtrl.text.isNotEmpty){
                              context.read<LoaderHelper>().runWithHelper((){
                                VerifyDialog().verifiedDialog(context, 'Password Changed', () {
                                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainScreen, (routes)=> false);
                                });
                              });
                            }else{
                              CustomSnackbar.errorSnack(context, 'Enter new password to continue');
                            }
                          },
                          label: AppText.createNew,
                          color: ColorTools.defaultBtn,
                          textColor: Colors.black,
                        ),
                        TextButton(
                          onPressed: () {Navigator.popAndPushNamed(context, AppRoutes.login);},
                          child: Text(
                            "Back to Login",
                            style: TextStyle(color: ColorTools.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  

  Future<dynamic> setNewPassword(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorTools.primary,
        icon: const Icon(
          Icons.verified_outlined,
          size: 80.0,
          color: Colors.white,
        ),
        titleTextStyle: TextStyle(color: Colors.white),
        iconColor: ColorTools.primary,
        title: const Column(
          children: [
            Text(
              "Password Created!",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "Successfully",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.0),
            ),
          ],
        ),
        actions: [
          MButton(
            onPress: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.login);
            },
            label: 'Continue',
            color: Colors.white,
            textColor: Colors.black,
          ),
        ],
      ),
    );
  }
}
