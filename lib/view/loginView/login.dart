import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';
import 'package:leli/core/utils/widgets/mform.dart';
import 'package:provider/provider.dart';
import '../../core/constant/app_colors.dart';
import '../../core/constant/strings.dart';
import '../../core/utils/shapes/curve_box.dart';
import '../../viewModel/AuthViewModel/login_view_model.dart';


class LoginInScreen extends StatelessWidget {
  const LoginInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LoginViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: GradientCont(
           alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Center(
                  child: Column(
                    children: [
                      const Image(image: AssetImage("Assets/logo/blueLogo.png"), height: 100),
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
                        style: TextStyle(color: const Color.fromARGB(255, 30, 32, 153)),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
                
             CurveBox(
              all: 15.0,
              height: 450,
              topRadius: 50,
              color: Colors.white,
              borderColor: Colors.blue.shade50,
              borderWidth: 1.0,
               child: Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     const SizedBox(height: 10),
                  // Email field
                  _label(AppText.emailLabel),
                  const SizedBox(height: 5),
                  _inputField(
                    controller: p.emailCtrl,
                    hint: AppText.emailText,
                    // errorText: p.emailError ? "That's an invalid email" : null,
                    // onChanged: p.validateEmail,
                  ),
                  Text(p.mailError? "That`s an invalid email": "", style: TextStyle(color: Colors.red),),
                    
                    
                    SizedBox(height: 10),
                  _label(AppText.passwordLabel),
                  SizedBox(height: 5),
                  _passwordField(
                    controller: p.passwordCtrl,
                    obscure: p.obscurePassword,
                    onToggle: p.togglePassword,
                    
                  ),
                  p.passError? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Wrong password", style: TextStyle(color: Colors.red),),
                      
                      TextButton(
                        onPressed: (){
                          Navigator.pushNamed(context, '/reset');
                        },
                        child: Text("Forgot Password?click here", style: TextStyle(color: Colors.red),),
                      )
                    ],
                  ): SizedBox(height: 10,),
              
                  const SizedBox(height: 10),
                    // Login button
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: MButton(
                      color: p.isFormValid ? ColorTools.primary : ColorTools.defaultBtn,
                      textColor: p.isFormValid ? ColorTools.foreColor : Colors.black,
                      label: "Login",
                      onPress: () => p.isFormValid?(){
                            Navigator.pushNamed(context, '/login');
                        // For testing purpose only
                      }:null,
                          
                    ),
                  ),
                    
                  const SizedBox(height:20),
                   Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 100,
                                child: Divider(
                                color: Colors.grey,
                                ),
                              ),
                              const Text("Or Login with"),
                              SizedBox(
                                width: 100,
                                child: Divider(
                                  color: Colors.grey,
                                  
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Online Buttons widgets in MButton file
                              OnlineBtn(icon: Icons.g_mobiledata, onPressed: (){}),
                              SizedBox(width: 20),
                              OnlineBtn(icon: Icons.apple, onPressed: (){}, color: Colors.black,),
                              SizedBox(width: 20),
                              OnlineBtn(icon: Icons.facebook, onPressed: (){}),
                            ],
                          )]),),
                          SizedBox(height: 15),
                           Center(
                             child: Text.rich(
                              TextSpan(
                                text: "Don't have an account? ",
                                children: [
                                  TextSpan(
                                    text: "Create one",
                                    style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.popAndPushNamed(context, '/signIn');
                                      },
                                  ),
                                ],
                              ),
                            ),
                           ),
                  ]
                 ),
               ),
             )
            ],
          ),
        ),
        )
      ),
    );
  }

  static Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  static Widget _inputField({
    required TextEditingController controller,
    required String hint,
    String? errorText,
    Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: MForm(
          valController: controller,
          onChanged: onChanged,
          errorText: errorText,
          hint: hint,
          color: Colors.black
      ),
    );
  }

  static Widget _passwordField({
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
    Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: 
          MForm(hint: AppText.passwordText, onChanged: onChanged, color: Colors.black, valController: controller, isPassword: obscure, suffixIcon: IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: onToggle,
              ),),
        
    );
  }



}

