import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:leli/app.dart';
import 'package:leli/viewModel/AuthViewModel/login_view_model.dart';
import 'package:leli/viewModel/onboardsModel/ads_view_model.dart';
import 'package:leli/viewModel/onboardsModel/detailsViewModel.dart';
import 'package:leli/viewModel/AuthViewModel/reset_pass_view_model.dart';
import 'package:leli/viewModel/AuthViewModel/sign_in_view_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'viewModel/AuthViewModel/otp_view_model.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      statusBarColor: Colors.transparent,
    )
  );

  runApp( MultiProvider(
    providers: providers,
    child: MyApp(),
  ));
}

final List<SingleChildWidget> providers =[
  ChangeNotifierProvider(create: (_) => AdsViewModel()),
  ChangeNotifierProvider(create: (_) => DetailsViewModel()),
  ChangeNotifierProvider(create: (_) => SignInViewModel()),
  ChangeNotifierProvider(create: (_) => LoginViewModel()),
  ChangeNotifierProvider(create: (_) => OtpViewModel()),
  ChangeNotifierProvider(create: (_) => ResetPassViewModel()),
];
