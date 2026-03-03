
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:leli/config/routes/app_routes.dart';

class AdsViewModel extends ChangeNotifier{

  PageController pageControl = PageController();

   int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void onPageChanged(int index){
    _currentIndex = index;
    notifyListeners();
  }

  void nextPage(BuildContext context){
    if(_currentIndex < 2){
      pageControl.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    }else{
      Navigator.pushReplacementNamed(context, AppRoutes.detOnboard);
    }
    notifyListeners();
  }

  void skip(BuildContext context){
    Navigator.pushReplacementNamed(context, AppRoutes.detOnboard);
    notifyListeners();
  }


}