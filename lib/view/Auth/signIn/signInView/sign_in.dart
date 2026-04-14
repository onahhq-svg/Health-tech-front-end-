import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/core/utils/widgets/animated_snackbar.dart';
import 'package:leli/core/utils/widgets/custom_rich_text.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/form_widget.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';
import 'package:leli/core/utils/widgets/mform.dart';
import 'package:leli/core/validator/validator.dart';
import 'package:leli/viewModel/AuthViewModel/auth_provider.dart';
import 'package:leli/viewModel/sign_in_view_model.dart';
import 'package:provider/provider.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/utils/shapes/curve_box.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final formKey = GlobalKey<FormState>();
  final nameKey = GlobalKey<FormFieldState>();
  final mailKey = GlobalKey<FormFieldState>();
  final pwdKey = GlobalKey<FormFieldState>();
  final confirmPwdKey = GlobalKey<FormFieldState>();

  bool pwdObscure = true;
  bool confirmPwdObscure = true;
  bool agreed = false;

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

  void agreeToTerm() {
    setState(() {
      agreed = !agreed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AuthProvider>();
    final loader = context.watch<LoaderHelper>();

    return Scaffold(
      backgroundColor: ColorTools.scaffoldBg,
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.topRight,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      const Image(
                        image: AssetImage(AppText.smallLogo),
                        height: 100,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        AppText.accountTitle,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppText.accountSub,
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),

                SizedBox(
                  height: 650,
                  child: Form(
                    key: formKey,
                    child: CurveBox(
                      all: 10.0,
                      paddingAll: 10,
                      topRadius: 50,
                      // color: Colors.tra,
                      borderColor: Colors.blue.shade50,
                      borderWidth: 1.0,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            //Name field
                            _label(AppText.nameLabel),
                            const SizedBox(height: 5),
                            FormWidget(
                              hintText: 'Enter your full name',
                              fieldKey: nameKey,
                              valController: p.nameCtrl,
                              validator: (val) =>
                                  Validator.validateText(val, 'Full Name'),
                              onChanged: (val) =>
                                  nameKey.currentState?.validate(),
                            ),
                            const SizedBox(height: 10),
                            //End name field
                            //Email field
                            _label(AppText.emailLabel),
                            const SizedBox(height: 5),
                            FormWidget(
                              hintText: 'example@example.com',
                              fieldKey: mailKey,
                              valController: p.mailCtrl,
                              validator: (val) => Validator.validateEmail(val),
                              onChanged: (val) =>
                                  mailKey.currentState?.validate(),
                            ),
                            const SizedBox(height: 10),

                            // Password field
                            _label(AppText.passwordLabel),
                            const SizedBox(height: 5),
                            FormWidget(
                              hintText: 'enter password',
                              fieldKey: pwdKey,
                              valController: p.pwdCtrl,
                              obscure: pwdObscure,
                              validator: (val) {
                                p.validatePassword(val ?? '');
                              },
                              onChanged: (val) =>
                                  pwdKey.currentState?.validate(),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  togglePassword();
                                },
                                icon: pwdObscure
                                    ? Icon(Icons.visibility_off_outlined)
                                    : Icon(Icons.visibility_outlined),
                              ),
                            ),
                            SizedBox(height: 2),
                            // // Password rules
                            p.pwdCtrl.text.isNotEmpty
                                ? SignViewModel.passwordRules(p)
                                : SizedBox.shrink(),

                            const SizedBox(height: 10),
                            _label(AppText.confirmPassword),
                            const SizedBox(height: 5),
                            FormWidget(
                              hintText: 'confirm password',
                              obscure: confirmPwdObscure,
                              valController: p.confirmPwdCtrl,
                              fieldKey: confirmPwdKey,
                              validator: (val) =>
                                  Validator.validateConfirmPassword(
                                    firstPassword: p.pwdCtrl.text,
                                    value: val,
                                  ),
                              onChanged: (val) =>
                                  confirmPwdKey.currentState!.validate(),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  toggleCfmPassword();
                                },
                                icon: confirmPwdObscure
                                    ? Icon(Icons.visibility_off_outlined)
                                    : Icon(Icons.visibility_outlined),
                              ),
                            ),

                            // const SizedBox(height: 8.0),
                            Row(
                              children: [
                                Checkbox(
                                  value: agreed,
                                  onChanged: (val) => agreeToTerm(),
                                  activeColor: ColorTools.buttonHover,
                                  side: BorderSide(color: ColorTools.primary, width: 1.5),
                                  // focusColor: Colors.white,
                                ),
                                Expanded(
                                  child: Text.rich(
                                    style: TextStyle(fontSize: 13),
                                    TextSpan(
                                      text: "I agree to the ",
                                      children: [
                                        TextSpan(
                                          text: "Terms of Service",
                                          style: TextStyle(color: Colors.blue),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {},
                                        ),
                                        TextSpan(text: " and "),
                                        TextSpan(
                                          text: "Privacy Policy",
                                          style: TextStyle(color: Colors.blue),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 5),
                            //Create account button
                            SizedBox(
                              width: double.infinity,
                              height: 40,
                              child: MButton(
                                label: AppText.create,
                                textColor: Colors.black,
                                loading: loader.loading,
                                onPress: () async {
                                  FocusScope.of(context).unfocus();
                                  if (formKey.currentState!.validate() && agreed) {
                                    context.read<LoaderHelper>().runWithHelper(
                                      () {
                                        CustomSnackbar.successSnack(
                                          context: context, message: 'You have sign up successfully',);

                                        //register function
                                        Navigator.popAndPushNamed(context, AppRoutes.otp);
                                      },
                                    );

                                  } else {
                                    CustomSnackbar.errorSnack(
                                      context,
                                      'Fill all the required fields',
                                    );
                                  }
                                  // Navigator.pushNamed(context, AppRoutes.otp);
                                },
                              ),
                            ),

                            const SizedBox(height: 15),
                            //Other Sign Up options
                            Center(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 100,
                                        child: Divider(color: Colors.grey),
                                      ),
                                      const Text("Or Sign Up with"),
                                      SizedBox(
                                        width: 100,
                                        child: Divider(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(
                                        Icons.g_mobiledata,
                                        size: 32,
                                        color: Colors.blue,
                                      ),
                                      SizedBox(width: 20),
                                      Icon(
                                        Icons.apple,
                                        size: 28,
                                        color: Colors.blue,
                                      ),
                                      SizedBox(width: 20),
                                      Icon(
                                        Icons.facebook,
                                        size: 28,
                                        color: Colors.blue,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8.0),
                                  CustomRichText(
                                    title: "Already have an account? ",
                                    subtitle: "login",
                                    onPressed: () {
                                      Navigator.popAndPushNamed(
                                        context,
                                        AppRoutes.login,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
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

  static Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
