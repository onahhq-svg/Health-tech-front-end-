import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/mbtn.dart';
import 'package:leli/core/utils/widgets/mform.dart';
import 'package:provider/provider.dart';
import '../../core/constant/app_colors.dart';
import '../../core/constant/strings.dart';
import '../../core/utils/shapes/curve_box.dart';
import '../../viewModel/AuthViewModel/sign_in_view_model.dart';


class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SignInViewModel>();

    return Scaffold(
      backgroundColor: ColorTools.scaffoldBg,
      body: SafeArea(
        // Gradient Background
        child: GradientCont(
          alignment: Alignment.topRight,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Center(
                  child: Column(
                    children: [
                      const Image(image: AssetImage("Assets/logo/blueLogo.png"), height: 100),
                      const SizedBox(height: 15),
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
                        style: TextStyle(color: Colors.black12),
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
                  
               CurveBox(
                all: 15.0,
                height: 600,
                topRadius: 50,
                color: Colors.white,
                borderColor: Colors.blue.shade50,
                borderWidth: 1.0,
                 child: SingleChildScrollView(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       const SizedBox(height: 12),
                      //Name field
                    _label(AppText.nameLabel),
                    const SizedBox(height: 5),
                    _inputField(
                      controller: p.fullNameCtrl,
                      hint: AppText.fullNameText,
                      // onChanged: p.validateName, 
                      // errorText: p.nameError,
                    ),Text(""),
                    // Text(p.nameError ? "Name cannot be empty" : "", style: TextStyle(color: Colors.red),),
                      const SizedBox(height: 10),
                      //End name field
                    //Email field
                    _label(AppText.emailLabel),
                    const SizedBox(height: 5),
                    _inputField(
                      controller: p.emailCtrl,
                      hint: AppText.emailText,
                      // errorText: p.emailError ? "That's an invalid email" : null,
                      onChanged: p.validateEmail,
                    ),
                    Text(p.emailError ? "That's an invalid email" : '', style: TextStyle(color: Colors.red),),
                      const SizedBox(height: 10),

                      // Password field
                    _label(AppText.passwordLabel),
                    const SizedBox(height: 5),
                    _passwordField(
                      controller: p.passwordCtrl,
                      obscure: p.obscurePassword,
                      onToggle: p.togglePassword,
                      onChanged: p.validatePassword,
                    ),
                    SizedBox(height: 2),
                    // Password rules
                    p.passwordCtrl.text.isNotEmpty ? _passwordRules(p) : SizedBox.shrink(),
                      
                      const SizedBox(height: 10),
                    _label(AppText.confirmPassword),
                    const SizedBox(height: 5),
                    _passwordField(
                      controller: p.confirmPasswordCtrl,
                      obscure: p.obscureConfirmPassword,
                      onToggle: p.toggleConfirmPassword,
                    ),
                      
                    // const SizedBox(height: 8.0),
                      
                    Row(
                      children: [
                        Checkbox(value: p.agreed, onChanged: (val)=> p.agreeToTerm(), activeColor: ColorTools.buttonHover,),
                        Expanded(
                          child: Text.rich(
                            style: TextStyle(fontSize: 13),
                            TextSpan(
                              text: "I agree to the ",
                              children: [
                                TextSpan(
                                  text: "Terms of Service",
                                  style: TextStyle(color: Colors.blue),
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
                      
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: MButton(
                        label: AppText.create,
                        textColor: Colors.black,
                        color: p.isFormValid ? ColorTools.primary : ColorTools.defaultBtn,
                        // onPress: () => p.isFormValid ? null : p.validateName(p.fullNameCtrl.text), 
                        onPress: ()=> Navigator.popAndPushNamed(context, '/otp'),
                            
                      ),
                    ),
                      
                    const SizedBox(height: 15),
                      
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
                              const Text("Or Sign Up with"),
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
                            children: const [
                              Icon(Icons.g_mobiledata, size: 32, color: Colors.blue,),
                              SizedBox(width: 20),
                              Icon(Icons.apple, size: 28, color: Colors.blue,),
                              SizedBox(width: 20),
                              Icon(Icons.facebook, size: 28, color: Colors.blue,),
                            ],
                          ),
                          SizedBox(height: 8.0),
                          Text.rich(
                            TextSpan(
                              text: "Already have an account? ",
                              children: [
                                TextSpan(
                                  text: "login",
                                  style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.popAndPushNamed(context, '/login');
                                    },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ]
                   ),
                 ),
               )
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

  static Widget _inputField({
    required TextEditingController controller,
    required String hint,
    String? errorText,
    Function(String)? onChanged,
  }) {
    return MForm(
      size: 50,
        valController: controller,
        onChanged: onChanged,
        errorText: errorText,
        hint: hint,
        color: Colors.black
    );
  }

  static Widget _passwordField({
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
    Function(String)? onChanged,
  }) {
    return MForm(
      size: 50,
      hint: AppText.passwordText, onChanged: onChanged, color: Colors.black, valController: controller, isPassword: obscure, suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off : Icons.visibility), onPressed: onToggle, color: Colors.grey,
        ),
        );
  }

  static Widget _passwordRules(SignInViewModel p) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _rule("Minimum of 8 characters", p.minLength),
            _rule("Uppercase letter", p.upperCase),
          ],
        ),
        
        _rule("At least 1 special character", p.specialChar),
        
      ],
    );
  }

  static Widget _rule(String text, bool valid) {
    return Row(
      children: [
        Icon(
          valid ? Icons.check_circle : Icons.radio_button_unchecked,
          color: valid ? Colors.blue : Colors.red,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(color: valid ? Colors.black : Colors.red)),
      ],
    );
  }
}
