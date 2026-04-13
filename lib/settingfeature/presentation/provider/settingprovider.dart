import 'package:flutter/material.dart';

class Settingprovider extends ChangeNotifier {
  int selectedIndex = 0;
  String feedbacktext = "";

  void rating(int value) {
    selectedIndex = value;
    notifyListeners();
  }

  void feedback(String text){
    feedbacktext=text;
    notifyListeners();
  }

  void reset(){
    selectedIndex=0;
    feedbacktext="";
    notifyListeners();
  }
}
