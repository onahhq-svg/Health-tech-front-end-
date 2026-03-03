import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/animated_snackbar.dart';
import 'package:leli/core/utils/widgets/custom_rich_text.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/widgets/form_widget.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';
import 'package:leli/viewModel/AuthViewModel/auth_provider.dart';
import 'package:provider/provider.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/constant/strings.dart';
import '../../../core/utils/shapes/curve_box.dart';
import '../../../core/validator/validator.dart';

class LoginInScreen extends StatefulWidget {
  const LoginInScreen({super.key});

  @override
  State<LoginInScreen> createState() => _LoginInScreenState();

  static Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}

class _LoginInScreenState extends State<LoginInScreen> {
  final formKey = GlobalKey<FormState>();
  final mailKey = GlobalKey<FormFieldState>();
  final pwdKey = GlobalKey<FormFieldState>();
  final mailCtrl = TextEditingController();
  final pwdCtrl = TextEditingController();
  bool obscurePassword = true;

  void togglePassword() {
    setState(() {
      obscurePassword = !obscurePassword;
    });
    // print(obscurePassword);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AuthProvider>();
    // final loader = context.watch<LoaderHelper>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      const Image(
                        image: AssetImage(AppText.smallLogo),
                        height: 100,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        AppText.welcome,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppText.welSub,
                        style: TextStyle(color: Colors.black38),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                Form(
                  key: formKey,
                  child: CurveBox(
                    all: 15.0,
                    height: 470,
                    topRadius: 50,
                    color: Colors.white,
                    paddingAll: 15,
                    borderColor: Colors.blue.shade50,
                    borderWidth: 1.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),
                        // Email field
                        LoginInScreen._label(AppText.emailLabel),
                        const SizedBox(height: 5),
                        FormWidget(
                          hintText: "example@exampl.com",
                          valController: mailCtrl,
                          fieldKey: mailKey,
                          validator: (val) => Validator.validateEmail(val),
                          onChanged: (val) => mailKey.currentState?.validate(),
                        ),

                        SizedBox(height: 10),
                        LoginInScreen._label(AppText.passwordLabel),
                        SizedBox(height: 5),
                        FormWidget(
                          hintText: '********',
                          valController: pwdCtrl,
                          obscure: obscurePassword,
                          fieldKey: pwdKey,
                          validator: (value) =>
                              Validator.validateLoginPass(value),
                          onChanged: (val) => pwdKey.currentState?.validate(),
                          suffixIcon: IconButton(
                            onPressed: () => togglePassword(),
                            icon: obscurePassword
                                ? Icon(Icons.visibility_off_outlined)
                                : Icon(Icons.visibility_outlined),
                          ),
                        ),

                        p.loginPwdError
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Text(
                                  //   "Wrong password",
                                  //   style: TextStyle(color: Colors.red),
                                  // ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.resetMail,
                                      );
                                    },
                                    child: Text(
                                      "Forgot Password?click here",
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              )
                            : SizedBox(height: 10),

                        const SizedBox(height: 10),
                        // Login button
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: MButton(
                            color: ColorTools.defaultBtn,
                            textColor: Colors.black,
                            label: "Login",
                            loading: context.watch<LoaderHelper>().loading,
                            onPress: () {
                              FocusScope.of(context).unfocus();
                              // print(loader.loading);
                              print(formKey.currentState!.validate());
                              if (formKey.currentState!.validate() &&
                                  pwdCtrl.text.isNotEmpty) {
                                context.read<LoaderHelper>().runWithHelper(() {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    AppRoutes.home,
                                    (route) => false,
                                  );
                                  CustomSnackbar.successSnack(
                                    context: context,
                                    message: 'Login Successfully',
                                  );
                                });
                              } else {
                                //   CustomSnackbar.errorSnack(
                                //     context,
                                //     'Filled all the required fields',
                                //   );

                                TopNotificationWidget(
                                  message: 'Successfully',
                                  backgroundColor: Colors.yellow,
                                  onDismissed: () {},
                                );
                              }
                              FocusScope.of(context).unfocus();
                              // For testing purpose only
                            },
                          ),
                        ),

                        const SizedBox(height: 30),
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
                                  const Text("Or Login with"),
                                  SizedBox(
                                    width: 100,
                                    child: Divider(color: Colors.grey),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Online Buttons widgets in MButton file
                                  OnlineBtn(
                                    icon: Icons.g_mobiledata,
                                    onPressed: () {},
                                  ),
                                  // SizedBox(width: 8.0),
                                  OnlineBtn(
                                    icon: Icons.apple,
                                    onPressed: () {},
                                    color: Colors.black,
                                  ),
                                  // SizedBox(width: 8.0),
                                  OnlineBtn(
                                    icon: Icons.facebook,
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Center(
                          child: CustomRichText(
                            title: 'Don`t have an account ',
                            subtitle: 'Create one',
                            onPressed: () {
                              Navigator.popAndPushNamed(
                                context,
                                AppRoutes.signUp,
                              );
                            },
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
}
