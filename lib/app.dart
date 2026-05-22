import 'package:flutter/material.dart';
import 'package:leli/Theme/app_theme.dart';
import 'package:leli/config/routes/app_routes.dart';
import 'package:leli/view/Auth/loginView/reset_pass.dart';
import 'package:leli/view/homeView/screens/home_view.dart';
import 'package:leli/view/homeView/screens/main_screen.dart';
import 'package:leli/view/onboards/details_onboard.dart';
import 'package:leli/view/onboards/oboard.dart';
import 'package:leli/view/onboards/splash_screen.dart';
import 'view/Auth/loginView/create_new_pass.dart';
import 'view/Auth/loginView/login.dart';
import 'view/Auth/signIn/signInView/otp_screen.dart';
import 'view/Auth/signIn/signInView/sign_in.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.

  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() =>
      setState(() => _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeAnimationStyle: AnimationStyle(),
      theme: BAppTheme.light,
      darkTheme: BAppTheme.dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        AppRoutes.onboard: (context) => OnboardPage(),
        AppRoutes.detOnboard : (context) => DetailsOnboard(),
        AppRoutes.signUp : (context) => SignInScreen(),
        AppRoutes.login : (context) => LoginInScreen(),
        AppRoutes.otp : (context) => OtpScreen(),
        AppRoutes.resetMail : (context) => ResetPass(),
        AppRoutes.forgetPwd : (context) => NewPassword(),

        AppRoutes.home : (context) => HomePage(),
        AppRoutes.mainScreen  : (context) => MainScreen(),

      },
    );
  }
}