import 'package:flutter/material.dart';

class Navigationprovider extends ChangeNotifier {
  int selectedIndex =-1;
  void changeIndex(int index){
    selectedIndex=index;
    notifyListeners();
  }

}