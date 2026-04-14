
import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/core/utils/Helper/loader_helper.dart';
import 'package:leli/core/utils/shapes/curve_box.dart';
import 'package:leli/core/utils/shapes/gradient_cont.dart';
import 'package:leli/core/utils/widgets/custom_rich_text.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/core/utils/widgets/form_widget.dart';
import 'package:leli/core/validator/validator.dart';
import 'package:provider/provider.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/constant/strings.dart';
import '../../../core/utils/widgets/mbtn.dart';

class ResetPass extends StatelessWidget {
  ResetPass({super.key});

  final formKey = GlobalKey<FormState>();
  final mailKey = GlobalKey<FormFieldState>();
  final mailCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: GradientCont(
          alignment: Alignment.topRight,
          focalAlignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(15, 30, 15, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                //Top section of the page
                Image(
                  image: AssetImage("Assets/logo/blueLogo.png"),
                  height: 100,
                ),
                SizedBox(height: 20.0),
                const Text(
                  "Reset Your Password",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    // fontFamily: 'Poppins',
                  ),
                ),
                SizedBox(
                  width: 250,
                  child: const Text(
                    "Enter the email associated with your account",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 15.0,
                      color: Colors.black38,
                    ),
                  ),
                ),

                const SizedBox(height: 30.0),
                // Ene of the top section

                //body section
                // Curve box column
                CurveBox(
                  all: 0,
                  borderWidth: 1.0,
                  borderColor: Colors.blue.shade50,
                  height: 400,
                  paddingAll: 15.0,
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 25.0),
                        // Email field
                        Text(
                          AppText.emailText,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        FormWidget(
                          hintText: 'sample@sample.com',
                          fieldKey: mailKey,
                          valController: mailCtrl,
                          onChanged: (val) => mailKey.currentState?.validate(),
                          validator: (val) => Validator.validateEmail(val),
                        ),
                        SizedBox(height: 15),
                        Text(AppText.passMessage),
                        const SizedBox(height: 30),

                        // Reset password button
                        MButton(
                          loading: context.watch<LoaderHelper>().loading,
                          onPress: () {
                            FocusScope.of(context).unfocus();
                            if(formKey.currentState!.validate()){
                              context.read<LoaderHelper>().runWithHelper((){
                                Navigator.popAndPushNamed(context, AppRoutes.forgetPwd,);
                              });
                            }else{
                              CustomSnackbar.errorSnack(context, 'Enter your emal address to continue');
                            }
                          },
                          label: 'Reset Password',
                          color: ColorTools.defaultBtn,
                          textColor: Colors.black,
                        ),
                        //Back to login button
                        TextButton(
                          onPressed: () {
                            Navigator.popAndPushNamed(context, AppRoutes.login);
                          },
                          child: const Text(
                            "Back to Login",
                            style: TextStyle(color: ColorTools.primary),
                          ),
                        ),
                        SizedBox(height: 10),
                        //Not registered? Sign up button
                        Center(
                          child: CustomRichText(
                            title: 'Not registered? ',
                            subtitle: 'Create account',
                            onPressed: () => Navigator.popAndPushNamed(
                              context,
                              AppRoutes.signUp,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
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
