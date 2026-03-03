import 'package:flutter/foundation.dart';

class LoaderHelper extends ChangeNotifier{

  bool _isLoading = false;

  bool get loading => _isLoading;


  Future<void> runWithHelper(Function action) async{
    try{
      _isLoading = true;
      await Future.delayed(Duration(seconds: 2), (){action();});
    }catch(e){
      print(e);
    }finally{
      _isLoading = false;
    }
      notifyListeners();
  }
}