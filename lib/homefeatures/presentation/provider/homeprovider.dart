
import 'package:flutter/material.dart';

class homeprovider extends ChangeNotifier {
  int? selectindex;
  int? hoverIndex;

  void setHove(int index) {
    hoverIndex = index;
    notifyListeners();
  }

  void clearHove(){
    hoverIndex=null;
    notifyListeners();
  }

  void setselected(int index){
    selectindex=index;
    notifyListeners();
  }
}
