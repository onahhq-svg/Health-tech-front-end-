import 'package:flutter/material.dart';
import 'package:leli/view/loginView/create_new_pass.dart';
import 'package:leli/view/loginView/login.dart';
import 'package:leli/view/loginView/reset_pass.dart';
import 'package:leli/view/onboards/details_onboard.dart';
import 'package:leli/view/onboards/oboard.dart';
import 'package:leli/view/onboards/splash_screen.dart';
import 'package:leli/view/signInView/sign_in.dart';

import 'view/signInView/otp_screen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/onboard': (context) => OnboardPage(),
        '/detailsOnboard' : (context) => DetailsOnboard(),
        '/signIn': (context) => SignInScreen(),
        '/login': (context) => LoginInScreen(),
        '/otp': (context) => OtpScreen(),
        '/reset': (context) => ResetPass(),
        '/newpass': (context) => NewPassword(),
      },
    );
  }
}