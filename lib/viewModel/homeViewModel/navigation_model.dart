import 'package:flutter/widgets.dart';
import 'package:leli/core/utils/widgets/custom_snackbar.dart';
import 'package:leli/view/homeView/screens/profile_view.dart';
import 'package:leli/view/homeView/screens/chat_screen.dart';
import 'package:leli/view/homeView/screens/home_view.dart';
import 'package:leli/view/homeView/screens/prof_details_view.dart';
import 'package:leli/view/homeView/screens/prof_views.dart';

class NavBarViewModel extends ChangeNotifier{
  int _selctedIndex = 0;
  bool _showNavBar = true;
  int get selectedIndex => _selctedIndex;
  bool get showNavBar => _showNavBar;

  void changePage(index){
    _selctedIndex = index;
    notifyListeners();
  }

  void onNavTap(int i, AnimationController fabController) {
    if (i == _selctedIndex) return;
    _selctedIndex = i;
    notifyListeners();
    if (i == 0) {
      fabController.reset();
      fabController.forward();
    }
    notifyListeners();
  }

  void showFab(){
    _selctedIndex = 1;
    notifyListeners();
  }

  void get toggleNav =>(bool show){
    if(_showNavBar != show){
      _showNavBar = show;
    }
    notifyListeners();
  };

  void showNav(){
    _showNavBar = true;
    notifyListeners();
  }
  void hideNav(){
    _showNavBar = false;
    notifyListeners();
  }


  List<Widget> screens = [
    HomePage(),
    ProfessionalsViewPage(onChatStart: (Map<String, dynamic> chat){},),
    ChatScreenView(),
    ProfilePage(),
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