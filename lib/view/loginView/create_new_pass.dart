import 'package:flutter/material.dart';
import 'package:leli/core/constant/strings.dart';
import 'package:leli/core/utils/shapes/curve_box.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/viewModel/AuthViewModel/reset_pass_view_model.dart';
import 'package:provider/provider.dart';

import '../../core/constant/app_colors.dart';
import '../../core/utils/widgets/mbtn.dart';
import '../../core/utils/widgets/mform.dart';



class NewPassword extends StatelessWidget {
  const NewPassword({super.key});


  @override
  Widget build(BuildContext context) {
    final p = context.watch<ResetPassViewModel>();

    return Scaffold(
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.topRight,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                Image(image: AssetImage("Assets/logo/blueLogo.png"), height: 100),
                SizedBox(height: 10,),
                Text(AppText.createNew, style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    fontFamily: 'Poppins'),),
                SizedBox(
                  width: 250,
                  child: Text(AppText.otherPass, textAlign: TextAlign.center,),
                ),
                const SizedBox(height: 20.0,),

                CurveBox(
                  height: 400,
                  all: 0,
                  borderWidth: 1.0,
                  borderColor: Colors.blue.shade50,
                  paddingAll: 8.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 25.0,),
                      //New Password Field
                      const Text("New Password", style: TextStyle(fontWeight: FontWeight.bold),),
                  const SizedBox(height: 10.0,),
                  _passwordField(controller: p.newPasswordCtrl, obscure: p.obscurePassword, onToggle: p.onToggle),
                 //Confirm Password Field
                  const SizedBox(height: 10.0,),
                  const Text("Confirm Password", style: TextStyle(fontWeight: FontWeight.bold),),
                  const SizedBox(height: 10.0,),
                  _passwordField(controller: p.confirnNewCtrl, obscure: p.obscurePassword, onToggle: p.onToggle),

                  const SizedBox(height: 25,),
                  MButton(onPress: () {
                      setNewPassword(context);
                  }, label: AppText.createNew, color: ColorTools.defaultBtn, textColor: Colors.black,),
                  TextButton(onPressed: (){}, child: Text("Back to Login", style: TextStyle(color: ColorTools.primary),))

                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> setNewPassword(BuildContext context) {
    return showDialog(context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorTools.primary,
        icon: const Icon(Icons.verified_outlined, size: 80.0, color: Colors.white,),
        titleTextStyle: TextStyle(color: Colors.white),
        iconColor: ColorTools.primary,
        title: const Column(
          children: [
            Text("Password Created!", style: TextStyle(fontWeight: FontWeight.bold),),
            Text("Successfully", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.0),),
          ],
        ),actions: [MButton(onPress: (){
        Navigator.pushNamed(context, '/login');
      }, label: 'Continue', color: Colors.white, textColor: Colors.black,)],
      ));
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
                icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                onPressed: onToggle,
              ),),
        
    );
  }


  }
