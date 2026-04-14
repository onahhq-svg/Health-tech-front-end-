import 'package:flutter/widgets.dart';

class HomeViewModel extends ChangeNotifier{

  int _selectSection = 0;
  int get selectSection => _selectSection;

  List<String> sections = ['Posts', 'Comments', 'Saved', 'Q & A session'];

  void changeSection(index){
    _selectSection = index;
    notifyListeners();
  }


}