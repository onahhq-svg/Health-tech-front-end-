import 'package:flutter/widgets.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/view/homeView/screens/account_view.dart';
import 'package:leli/view/homeView/screens/chat_screen.dart';
import 'package:leli/view/homeView/screens/home_view.dart';
import 'package:leli/view/homeView/screens/rate_screen.dart';
import 'package:leli/view/homeView/screens/prof_views.dart';

class NavBarViewModel extends ChangeNotifier{
  int _selctedIndex = 0;
  int get selectedIndex => _selctedIndex;

  void changePage(index){
    _selctedIndex = index;
    notifyListeners();
  }

  List<Widget> screens = [
    HomePage(),
    ProfessionalViews(),
    // RateScreenView(),
    ChatScreenView(),
    AccountView(),
  ];

  DateTime? whenPressed;
  Future<bool> willPopFunction(BuildContext context) async{

    final now = DateTime.now();
    if(whenPressed == null || now.difference(whenPressed!) > Duration(seconds: 2)){
      whenPressed = now;
      CustomSnackbar.warningSnack(context, 'Are you sure you want to exit');
      return  false;
    }
    return true;
  }
}