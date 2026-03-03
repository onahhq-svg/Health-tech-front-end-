

import 'package:flutter/widgets.dart';
import 'package:leli/config/routes/app_routes.dart';

import '../../core/constant/strings.dart';

class DetailsViewModel  extends ChangeNotifier{

  List<String> ageRanges = [AppText.ageRange, AppText.ageRange2,AppText.ageRange3, AppText.ageRange4, AppText.ageRange5];
  List<String> genderRanges = [AppText.female, AppText.male,AppText.non_B, AppText.mute,];

  String? _selectedAge;
  String? _selectedGender;
  
  String? get selectedAge => _selectedAge;
  String? get selectedGender => _selectedGender;

  void select(String? age){
    _selectedAge = age;
    notifyListeners();
  }

  void gender(String? gender){
    _selectedGender = gender;
    notifyListeners();
  }

  void saveDetails(){
    // Save details logic here
  }
  void skip(BuildContext context){
    Navigator.pushReplacementNamed(context, AppRoutes.signUp);
    notifyListeners();
  }

}