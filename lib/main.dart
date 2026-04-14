import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:leli/app.dart';
import 'package:leli/core/utils/widgets/dismiss_keyboard.dart';
import 'package:leli/dependencies/dependency_injection.dart';
import 'package:provider/provider.dart';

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
    providers: AppDependencies.providers,
    child: DismissKeyboard(child: MyApp()),
  ));
}


